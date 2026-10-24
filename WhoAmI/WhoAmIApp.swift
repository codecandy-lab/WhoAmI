//
//  WhoAmIApp.swift
//  WhoAmI
//
//  Firebase の部品コース「Authentication」の最小アプリ。
//  匿名ログインで、端末ごとのユーザー ID をもらう。
//

import FirebaseCore
import SwiftUI

@main
struct WhoAmIApp: App {
    init() {
        FirebaseApp.configure()
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}
