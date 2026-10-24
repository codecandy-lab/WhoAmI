//
//  ContentView.swift
//  WhoAmI
//

import FirebaseAuth
import SwiftUI

struct ContentView: View {
    // ログインしているユーザー。nil ならログインしていない
    @State private var user: User?
    @State private var status = ""

    var body: some View {
        VStack(spacing: 24) {
            Image(systemName: user == nil ? "person.crop.circle.badge.questionmark" : "person.crop.circle.badge.checkmark")
                .font(.system(size: 72))
                .foregroundStyle(user == nil ? Color.secondary : Color.green)

            if let user {
                Text("ログイン中")
                    .font(.headline)
                // uid は Firebase が付けた、このユーザーだけの ID
                Text(user.uid)
                    .font(.system(.body, design: .monospaced))
                    .textSelection(.enabled)
                Text(user.isAnonymous ? "匿名ユーザー" : "アカウントあり")
                    .foregroundStyle(.secondary)

                Button("ログアウト") {
                    signOut()
                }
                .buttonStyle(.bordered)
            } else {
                Text("ログインしていません")
                    .font(.headline)

                Button("匿名でログイン") {
                    Task { await signIn() }
                }
                .buttonStyle(.borderedProminent)
            }

            Text(status)
                .font(.footnote)
                .foregroundStyle(.secondary)
        }
        .padding()
        .onAppear {
            // ログインの状態が変わるたびに呼ばれる。起動時に「前回のログイン」が残っていればここで user が入る
            Auth.auth().addStateDidChangeListener { _, user in
                self.user = user
            }
        }
    }

    /// メールもパスワードも入れずに、この端末のためのユーザーを作る
    private func signIn() async {
        do {
            let result = try await Auth.auth().signInAnonymously()
            status = "ログインしました"
            print(result.user.uid)
        } catch {
            status = "ログインできませんでした: \(error.localizedDescription)"
        }
    }

    /// ログアウトすると、匿名ユーザーには二度と戻れない（次は新しいユーザーになる）
    private func signOut() {
        do {
            try Auth.auth().signOut()
            status = "ログアウトしました"
        } catch {
            status = "ログアウトできませんでした: \(error.localizedDescription)"
        }
    }
}

#Preview {
    ContentView()
}
