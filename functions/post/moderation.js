'use strict';
/**
 * Bushra's Post – message moderation (authoritative, runs on the server).
 *
 *   moderate(text) → { ok: true, text } | { ok: false, code, detail? }
 *
 * codes: empty · too_short · too_long · profanity · phone · link · email · handle · contact · name · spam
 *
 * The pipeline is deliberately tolerant to evasion: Arabic diacritics / tatweel / hamza variants /
 * ta-marbuta, Arabic-Indic and Persian digits, zero-width characters, repeated letters, "f u c k",
 * leetspeak, glued prefixes (وبال…) – while avoiding the classic false positives (كسر، كسب، زبون،
 * assalam…) by matching whole tokens only.
 *
 * Best effort, not a guarantee: names in particular are detected by context (see names.js).
 */
const BL = require('./blocklists');
const NM = require('./names');

const LIMITS = Object.freeze({ min: 8, max: 280, maxLines: 6 });

// ------------------------------------------------------------------ normalization
const RE_ZW = /[\u200B-\u200F\u202A-\u202E\u2060-\u2064\uFEFF]/g;
const RE_DIACRITICS = /[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED]/g;

function mapDigits(s) {
  return s
    .replace(/[\u0660-\u0669]/g, (c) => String(c.charCodeAt(0) - 0x0660))
    .replace(/[\u06F0-\u06F9]/g, (c) => String(c.charCodeAt(0) - 0x06f0))
    .replace(/[\u0966-\u096F]/g, (c) => String(c.charCodeAt(0) - 0x0966));
}

const AR_FOLD = {
  'أ': 'ا', 'إ': 'ا', 'آ': 'ا', 'ٱ': 'ا', 'ى': 'ي', 'ی': 'ي', 'ے': 'ي', 'ې': 'ي', 'ئ': 'ي', 'ة': 'ه', 'ۀ': 'ه', 'ہ': 'ه', 'ھ': 'ه', 'ە': 'ه',
  'ؤ': 'و', 'ک': 'ك', 'گ': 'ك', 'پ': 'ب', 'چ': 'ج', 'ژ': 'ز', 'ڤ': 'ف', 'ڈ': 'د', 'ٹ': 'ت', 'ڑ': 'ر', 'ں': 'ن', 'ء': '',
};
function foldArabic(s) {
  return s.replace(/[أإآٱىیےېئةۀہھەؤکگپچژڤڈٹڑںء]/g, (c) => AR_FOLD[c]);
}

function stripLatinAccents(s) {
  return s.replace(/[\u00C0-\u024F]/g, (ch) => ch.normalize('NFD').replace(/[\u0300-\u036f]/g, ''));
}

/** Common normalisation for BOTH user text and list entries. */
function prep(text) {
  let s = String(text == null ? '' : text);
  s = s.normalize('NFKC');
  s = s.replace(RE_ZW, '');
  s = mapDigits(s);
  s = s.replace(RE_DIACRITICS, '').replace(/\u0640/g, '');
  s = foldArabic(s);
  s = stripLatinAccents(s).toLowerCase();
  return s;
}

const LEET = { '0': 'o', '1': 'i', '3': 'e', '4': 'a', '5': 's', '7': 't', '8': 'b', '@': 'a', '$': 's', '!': 'i', '+': 't', '€': 'e', '£': 'l' };
/** Leetspeak view – only meaningful for Latin tokens. */
function leet(s) {
  return s.replace(/[0134578@$!+€£]/g, (c) => LEET[c]);
}

const collapse = (s) => s.replace(/(.)\1+/gu, '$1');
const tokenize = (s) => s.split(/[^\p{L}\p{M}\p{N}]+/u).filter(Boolean);

/** "f u c k" / "ك س" → adds the joined token for every run of 3+ (letters) / 2+ (Arabic) single-char tokens. */
function withJoinedRuns(tokens) {
  const out = tokens.slice();
  let run = [];
  const flush = () => {
    if (run.length >= 2) {
      out.push(run.join(''));
      // the run may hide several words: test every window of 3..10 letters too
      for (let a = 0; a < run.length; a++) for (let l = 3; l <= 10 && a + l <= run.length; l++) out.push(run.slice(a, a + l).join(''));
    }
    run = [];
  };
  for (const t of tokens) {
    if ([...t].length === 1 && /\p{L}/u.test(t)) run.push(t);
    else flush();
  }
  flush();
  return out;
}

const hasArabic = (t) => /[\u0600-\u06FF]/.test(t);
const hasLatin = (t) => /[a-z]/.test(t);

function buildSet(list) {
  const set = new Set();
  for (const e of list) {
    const p = prep(e).trim();
    if (!p) continue;
    set.add(p);
    const c = collapse(p);
    if ([...c].length >= 3) set.add(c);
  }
  return set;
}
const buildPhrases = (list) => [...new Set(list.map((e) => prep(e).replace(/[^\p{L}\p{M}\p{N}]+/gu, ' ').trim()).filter(Boolean))];

// ------------------------------------------------------------------ lists → sets (built once)
const EXACT_ALL = buildSet([
  ...BL.PROFANITY_AR_EXACT.filter((e) => [...e].length > 2),
  ...BL.PROFANITY_LATIN_EXACT, ...BL.PROFANITY_DEVANAGARI,
]);
const SHORT_STEMS = new Set(BL.PROFANITY_AR_EXACT.filter((e) => [...e].length <= 2).map((e) => prep(e)));
const LATIN_PREFIX = BL.PROFANITY_LATIN_PREFIX.map((e) => prep(e));
const PROFANITY_PHRASES = buildPhrases([...BL.PROFANITY_AR_PHRASES, ...BL.PROFANITY_LATIN_PHRASES]);
const AR_PREFIXES = ['و', 'ف', 'ب', 'ل', 'ك', 'ال', 'وال', 'بال', 'فال', 'لل', 'كال', 'ولل', 'يا', 'ويا'];

const PLATFORMS_STRONG = buildPhrases(BL.PLATFORMS_STRONG);
const PLATFORMS_WEAK = new Set(BL.PLATFORMS_WEAK);
const CONTACT_VERBS = buildPhrases(BL.CONTACT_VERBS);
const INTRO_DIRECT = buildPhrases([...BL.INTRO_PHRASES_AR, ...BL.INTRO_PHRASES_LATIN, ...BL.INTRO_PHRASES_OTHER]);
const INTRO_NEEDS_NAME = buildPhrases(BL.INTRO_NEEDS_NAME_LATIN);

const S = (arr) => new Set(arr.map((x) => prep(x)));
const NAMES_STRONG = S([...NM.NAMES_AR_STRONG, ...NM.NAMES_LATIN_STRONG]);
const NAMES_AMBIG = S([...NM.NAMES_AR_AMBIGUOUS, ...NM.NAMES_LATIN_AMBIGUOUS]);
const SACRED = S([...NM.SACRED_NAMES, ...NM.SACRED_LATIN]);
const DIVINE = S(NM.DIVINE_AFTER_YA);
const HONORIFICS = S([...NM.HONORIFICS, ...NM.HONORIFICS_LATIN]);
const TITLES = S(NM.TITLES_AR);
const RELATIONS_AR = S(NM.RELATIONS_AR);
const RELATIONS_LATIN = buildPhrases(NM.RELATIONS_LATIN);
const VOCATIVES_LATIN = S(NM.VOCATIVES_LATIN);
const SIGNATURE_WORDS = S(NM.SIGNATURE_WORDS);
const VOCATIVE_TITLES_AR = S(['اخي', 'اختي', 'ابن', 'بنت', 'حاج', 'حاجه', 'دكتور', 'دكتوره', 'استاذ', 'استاذه', 'شيخ', 'شيخه', 'سيد', 'معلم', 'كابتن', 'باشا', 'بيه', 'اخ', 'اخت', 'عم', 'خال', 'عمي', 'خالي', 'خاله', 'عمتي', 'طنط', 'ست', 'سيده']);

const NUMBER_WORDS = S([
  'صفر', 'واحد', 'اثنين', 'اتنين', 'اثنان', 'ثلاثه', 'تلاته', 'ثلاث', 'اربعه', 'اربع', 'خمسه', 'خمس', 'سته', 'ست', 'سبعه', 'سبع', 'ثمانيه', 'تمانيه', 'ثمان', 'تسعه', 'تسع', 'عشره',
  'zero', 'one', 'two', 'three', 'four', 'five', 'six', 'seven', 'eight', 'nine', 'oh', 'ten',
  'zéro', 'un', 'deux', 'trois', 'quatre', 'cinq', 'sept', 'huit', 'neuf', 'cero', 'uno', 'dos', 'tres', 'cuatro', 'cinco', 'seis', 'siete', 'ocho', 'nueve',
  'zero', 'uno', 'due', 'tre', 'quattro', 'cinque', 'sei', 'sette', 'otto', 'nove',
  'सिफर', 'एक', 'दो', 'तीन', 'चार', 'पांच', 'छह', 'सात', 'आठ', 'नौ', 'صفر', 'يك', 'دو', 'سه', 'چهار', 'پنج', 'شش', 'هفت', 'هشت', 'نه',
]);

const inPhrase = (joined, phrase) => joined.includes(` ${phrase} `);

// ------------------------------------------------------------------ profanity
function findProfanity(tokens, leetTokens, joined, joinedLeet) {
  for (const ph of PROFANITY_PHRASES) {
    if (inPhrase(joined, ph) || inPhrase(joinedLeet, ph) || inPhrase(collapse(joined), collapse(ph))) return ph;
  }
  const check = (tok) => {
    const cands = new Set([tok, collapse(tok)]);
    if (hasArabic(tok)) {
      for (const p of AR_PREFIXES) {
        if (tok.startsWith(p) && [...tok].length - [...p].length >= 3) {
          const rest = tok.slice(p.length);
          cands.add(rest);
          cands.add(collapse(rest));
        }
      }
      if (SHORT_STEMS.has(tok) || (tok.startsWith('ال') && SHORT_STEMS.has(tok.slice(2)))) return tok;
    } else if (SHORT_STEMS.has(tok)) {
      return tok;
    }
    for (const c of cands) if (EXACT_ALL.has(c)) return c;
    if (hasLatin(tok)) {
      const lt = collapse(tok);
      for (const stem of LATIN_PREFIX) if (tok.startsWith(stem) || lt.startsWith(collapse(stem))) return stem;
    }
    return null;
  };
  for (const tok of tokens) {
    const hit = check(tok);
    if (hit) return hit;
  }
  for (const tok of leetTokens) {
    if (!hasLatin(tok)) continue;
    const hit = check(tok);
    if (hit) return hit;
  }
  return null;
}

// ------------------------------------------------------------------ contact details
const RE_EMAIL = /[a-z0-9._%+-]{2,}\s*(?:@|\(\s*at\s*\)|\[\s*at\s*\]|\sat\s)\s*[a-z0-9-]{2,}\s*(?:\.|\(\s*dot\s*\)|\[\s*dot\s*\]|\sdot\s)\s*[a-z]{2,}/;
const RE_URL = new RegExp(
  '(?:https?:\\/\\/|www\\.|\\bt\\.me\\/|\\bwa\\.me\\/|\\bbit\\.ly|\\btinyurl|\\bdot\\s*com\\b|دوت\\s*كوم|\\.\\s*كوم\\b|' +
    '\\b[a-z0-9][a-z0-9\\-]{1,}\\.(?:com|net|org|io|me|co|info|app|xyz|ly|gl|link|click|top|site|online|shop|store|tk|ml|ga|cf|gq|ru|cn|eg|sa|ae|kw|qa|tv|ws|cc|vip|club|ai|gg|fm|to|in|pk|uk|us)\\b)',
  'u',
);
const RE_HANDLE = /(?:^|[\s(])@\s?[a-z0-9_.\u0600-\u06FF]{3,}/u;
// eslint-disable-next-line no-misleading-character-class
const RE_PHONE_SEQ = /(?:\+|00)?\d(?:[\s\-.()/_\uFE0F\u20E3]*\d){6,}/g;
const RE_DATE = /^\d{1,2}[/\-.]\d{1,2}[/\-.]\d{2,4}$/;

function findContact(p, tokens, leetTokens, joined) {
  if (RE_EMAIL.test(p)) return 'email';
  if (RE_URL.test(p)) return 'link';
  if (RE_HANDLE.test(p)) return 'handle';

  for (const m of p.matchAll(RE_PHONE_SEQ)) {
    const raw = m[0].trim();
    const digits = raw.replace(/\D/g, '');
    if (RE_DATE.test(raw)) continue;
    const contiguous = /\d{7,}/.test(raw);
    if (contiguous || digits.length >= 8) return 'phone';
  }

  // number written in words / mixed: six or more number tokens in a row
  let run = 0;
  for (const t of tokens) {
    const isNum = NUMBER_WORDS.has(t) || /^\d{1,2}$/.test(t) || (t.startsWith('و') && NUMBER_WORDS.has(t.slice(1)));
    run = isNum ? run + 1 : 0;
    if (run >= 6) return 'phone';
  }

  for (const pl of PLATFORMS_STRONG) if (inPhrase(joined, pl) || inPhrase(collapse(joined), collapse(pl))) return 'contact';
  for (const v of CONTACT_VERBS) if (inPhrase(joined, v)) return 'contact';

  const weak = leetTokens.some((t) => PLATFORMS_WEAK.has(t));
  if (weak && (/\d{3,}/.test(p) || /@/.test(p))) return 'contact';
  return null;
}

// ------------------------------------------------------------------ names (context based)
const isStrong = (t) => !!t && NAMES_STRONG.has(t);
const isAnyName = (t) => !!t && (NAMES_STRONG.has(t) || NAMES_AMBIG.has(t));

/** A sacred name next to an honorific («سيدنا محمد» / «صلى الله على محمد») is not a private person. */
function sacredGuard(toks, i) {
  const t = toks[i];
  if (!SACRED.has(t)) return false;
  for (const j of [i - 2, i - 1, i + 1, i + 2]) if (j >= 0 && j < toks.length && HONORIFICS.has(toks[j])) return true;
  return false;
}

/** «لأحمد» / «واحمد» / «بسارة» → the bare name, when the glued letter is just a preposition/conjunction. */
function canonName(t) {
  if (NAMES_STRONG.has(t)) return t;
  if (/^[لوبف]/.test(t) && [...t].length >= 4 && NAMES_STRONG.has(t.slice(1))) return t.slice(1);
  return t;
}

function findName(p, rawTokens, joined) {
  const tokens = rawTokens.map(canonName);
  // 1) explicit introductions
  for (const ph of INTRO_DIRECT) if (inPhrase(joined, ph)) return `intro:${ph}`;

  const n = tokens.length;
  for (let i = 0; i < n; i++) {
    const t = tokens[i];
    const next = tokens[i + 1];
    const next2 = tokens[i + 2];

    // 2) "أنا أحمد" / "I am Sara"
    if (t === 'انا' && isStrong(next) && !sacredGuard(tokens, i + 1)) return `anta:${next}`;
    for (const ph of INTRO_NEEDS_NAME) {
      const parts = ph.split(' ');
      if (parts.every((x, k) => tokens[i + k] === x) && isStrong(tokens[i + parts.length])) return `intro:${tokens[i + parts.length]}`;
    }

    // 3) vocative «يا X» (not invocations of Allah) – also glued «ياأحمد»
    if (t === 'يا' && next && !DIVINE.has(next)) {
      const cand = VOCATIVE_TITLES_AR.has(next) || TITLES.has(next) ? next2 : next;
      if (isStrong(cand) && !DIVINE.has(cand) && !sacredGuard(tokens, VOCATIVE_TITLES_AR.has(next) || TITLES.has(next) ? i + 2 : i + 1)) return `vocative:${cand}`;
    }
    if (t.startsWith('يا') && [...t].length > 3) {
      const rest = t.slice(2);
      if (isStrong(rest) && !DIVINE.has(rest)) return `vocative:${rest}`;
    }

    // 4) titles + name («الأخ أحمد»), «إلى (الأخ) X»
    if (TITLES.has(t) && isStrong(next) && !sacredGuard(tokens, i + 1)) return `title:${next}`;
    if (t === 'الي') {
      const cand = TITLES.has(next) ? next2 : next;
      if (isStrong(cand) && !sacredGuard(tokens, TITLES.has(next) ? i + 2 : i + 1)) return `to:${cand}`;
    }

    // 5) relation + name («أخي محمد» / «لأختي نور»)
    const rel = RELATIONS_AR.has(t) ? t : t.startsWith('ل') && RELATIONS_AR.has(t.slice(1)) ? t.slice(1) : null;
    if (rel) {
      let at = i + 1;
      if (tokens[at] === 'اسمه' || tokens[at] === 'اسمها' || tokens[at] === 'واسمه') at++;
      if (isAnyName(tokens[at]) && !sacredGuard(tokens, at)) return `relation:${tokens[at]}`;
    }
    if ((t === 'اسمه' || t === 'اسمها') && isAnyName(next)) return `named:${next}`;

    // 6) two first names in a row = a full name
    if (isStrong(t) && isStrong(next) && t !== 'عبد') {
      const guarded = sacredGuard(tokens, i) || sacredGuard(tokens, i + 1);
      if (!guarded) return `fullname:${t} ${next}`;
    }

    // Latin vocatives / titles: "dear ahmed", "brother sara"
    if (VOCATIVES_LATIN.has(t) && isStrong(next) && !sacredGuard(tokens, i + 1)) return `vocative:${next}`;
  }

  // Latin relations: "my brother ahmed"
  for (const rel of RELATIONS_LATIN) {
    const parts = rel.split(' ');
    for (let i = 0; i + parts.length < n; i++) {
      if (parts.every((x, k) => tokens[i + k] === x) && isAnyName(tokens[i + parts.length]) && !sacredGuard(tokens, i + parts.length)) {
        return `relation:${tokens[i + parts.length]}`;
      }
    }
  }

  // 7) a signature line: "- أحمد" / "من: سارة" / "Regards, Ali"
  for (const line of p.split('\n')) {
    const lt = tokenize(line);
    if (lt.length < 1 || lt.length > 4) continue;
    if (lt.some((x) => HONORIFICS.has(x) || DIVINE.has(x))) continue;
    if (lt.every((x) => SIGNATURE_WORDS.has(x) || isAnyName(x) || TITLES.has(x)) && lt.some((x) => isStrong(x))) return `signature:${line.trim()}`;
  }
  return null;
}

// ------------------------------------------------------------------ spam / sanity
function findSpam(raw, tokens) {
  if (/(.)\1{7,}/u.test(raw)) return 'repeat_char';
  const letters = (raw.match(/\p{L}/gu) || []).length;
  const nonSpace = raw.replace(/\s/g, '').length;
  if (letters < 6 || (nonSpace > 0 && letters / nonSpace < 0.5)) return 'few_letters';
  let same = 1;
  for (let i = 1; i < tokens.length; i++) {
    same = tokens[i] === tokens[i - 1] ? same + 1 : 1;
    if (same >= 8) return 'repeat_word';
  }
  if ((raw.match(/\p{Extended_Pictographic}/gu) || []).length > 12) return 'emoji';
  return null;
}

// ------------------------------------------------------------------ public API
/** Trim, strip control chars, collapse blank lines / spaces. Does NOT change the words. */
function clean(text) {
  let s = String(text == null ? '' : text);
  // eslint-disable-next-line no-control-regex
  s = s.replace(/\r\n?/g, '\n').replace(/[\u0000-\u0008\u000B\u000C\u000E-\u001F\u007F]/g, '');
  s = s.replace(/[ \t\u00A0]+/g, ' ').replace(/ ?\n ?/g, '\n').replace(/\n{3,}/g, '\n\n').trim();
  return s;
}

function moderate(input) {
  const text = clean(input);
  const len = [...text].length;
  if (len === 0) return { ok: false, code: 'empty' };
  if (len < LIMITS.min) return { ok: false, code: 'too_short' };
  if (len > LIMITS.max || text.split('\n').length > LIMITS.maxLines) return { ok: false, code: 'too_long' };

  const p = prep(text);
  const pl = leet(p);
  const tokens = withJoinedRuns(tokenize(p));
  const leetTokens = withJoinedRuns(tokenize(pl));
  const joined = ` ${tokenize(p).join(' ')} `;
  const joinedLeet = ` ${tokenize(pl).join(' ')} `;

  const bad = findProfanity(tokens, leetTokens, joined, joinedLeet);
  if (bad) return { ok: false, code: 'profanity', detail: bad };

  const contact = findContact(p, tokenize(p), tokenize(pl), joined);
  if (contact) return { ok: false, code: contact };

  const name = findName(p, tokenize(p), joined);
  if (name) return { ok: false, code: 'name', detail: name };

  const spam = findSpam(text, tokenize(p));
  if (spam) return { ok: false, code: 'spam', detail: spam };

  return { ok: true, text };
}

module.exports = { moderate, clean, prep, tokenize, LIMITS };
