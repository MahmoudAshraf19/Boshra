import BackgroundTasks
import Flutter
import UIKit

@main
@objc class AppDelegate: FlutterAppDelegate, FlutterImplicitEngineDelegate {
  private let prayerRefreshTaskId = "com.app.boshra.prayerRefresh"

  override func application(
    _ application: UIApplication,
    didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?
  ) -> Bool {
    if #available(iOS 13.0, *) {
      BGTaskScheduler.shared.register(
        forTaskWithIdentifier: prayerRefreshTaskId,
        using: nil
      ) { [weak self] task in
        guard let refreshTask = task as? BGAppRefreshTask else {
          task.setTaskCompleted(success: false)
          return
        }
        self?.handlePrayerRefresh(task: refreshTask)
      }
    }
    return super.application(application, didFinishLaunchingWithOptions: launchOptions)
  }

  override func applicationDidEnterBackground(_ application: UIApplication) {
    super.applicationDidEnterBackground(application)
    if #available(iOS 13.0, *) {
      schedulePrayerRefresh()
    }
  }

  @available(iOS 13.0, *)
  private func schedulePrayerRefresh() {
    let request = BGAppRefreshTaskRequest(identifier: prayerRefreshTaskId)
    request.earliestBeginDate = Date(timeIntervalSinceNow: 12 * 60 * 60)
    do {
      try BGTaskScheduler.shared.submit(request)
    } catch {
      // Best-effort scheduling: iOS may defer or reject depending on battery/system policy
    }
  }

  @available(iOS 13.0, *)
  private func handlePrayerRefresh(task: BGAppRefreshTask) {
    schedulePrayerRefresh()
    task.expirationHandler = {
      task.setTaskCompleted(success: false)
    }
    task.setTaskCompleted(success: true)
  }

  func didInitializeImplicitFlutterEngine(_ engineBridge: FlutterImplicitEngineBridge) {
    GeneratedPluginRegistrant.register(with: engineBridge.pluginRegistry)
  }
}
