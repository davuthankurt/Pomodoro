//
//  NotificationManager.swift
//  PomodoroApp
//
//  Created by Davuthan Kurt on 10.05.2026.
//

import UserNotifications

struct NotificationManager {
    static func requestAuthorization() {
        UNUserNotificationCenter.current().requestAuthorization(options: [.alert, .sound, .badge]) { granted, error in
            if let error = error {
                print("Notification Error: \(error)")
            }
        }
    }

    static func scheduleNotification(in timeInterval: TimeInterval, title: String, body: String) {

        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()

        let content = UNMutableNotificationContent()
        content.title = title
        content.body = body
        content.sound = .default

        let trigger = UNTimeIntervalNotificationTrigger(timeInterval: timeInterval, repeats: false)
        let request = UNNotificationRequest(identifier: "PomodoroTimer", content: content, trigger: trigger)

        UNUserNotificationCenter.current().add(request)
    }

    static func cancelNotifications() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }
}
