import SwiftUI
import UIKit
import WebKit

extension UIColor {
    /// Tło zgodne z tłem strony w jasnym i ciemnym motywie.
    static let appBackground = UIColor { traits in
        traits.userInterfaceStyle == .dark
            ? UIColor(red: 22 / 255, green: 22 / 255, blue: 22 / 255, alpha: 1)
            : UIColor.white
    }
}

/// Kalkulator (index.html w pakiecie aplikacji) z mostem do funkcji systemu:
/// zapis szkicu, schowek oraz zapis i udostępnianie pliku programu.
struct WebView: UIViewRepresentable {
    func makeCoordinator() -> Coordinator { Coordinator() }

    func makeUIView(context: Context) -> WKWebView {
        let configuration = WKWebViewConfiguration()
        configuration.userContentController.add(context.coordinator, name: "app")

        let webView = WKWebView(frame: .zero, configuration: configuration)
        webView.navigationDelegate = context.coordinator
        webView.isOpaque = false
        webView.backgroundColor = .appBackground
        webView.scrollView.backgroundColor = .appBackground
        webView.scrollView.keyboardDismissMode = .interactive
        #if DEBUG
        webView.isInspectable = true
        #endif

        context.coordinator.webView = webView
        context.coordinator.load()
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {}

    final class Coordinator: NSObject, WKScriptMessageHandler, WKNavigationDelegate {
        weak var webView: WKWebView?
        private let stateKey = "sketch"

        func load() {
            guard let webView,
                  let page = Bundle.main.url(forResource: "index", withExtension: "html") else { return }
            let controller = webView.configuration.userContentController
            controller.removeAllUserScripts()
            if let state = UserDefaults.standard.string(forKey: stateKey),
               let data = try? JSONEncoder().encode(state),
               let literal = String(data: data, encoding: .utf8) {
                controller.addUserScript(WKUserScript(source: "window.nativeState = \(literal);",
                                                      injectionTime: .atDocumentStart,
                                                      forMainFrameOnly: true))
            }
            webView.loadFileURL(page, allowingReadAccessTo: page.deletingLastPathComponent())
        }

        func userContentController(_ controller: WKUserContentController,
                                   didReceive message: WKScriptMessage) {
            guard let body = message.body as? [String: String],
                  let type = body["type"], let value = body["value"] else { return }
            switch type {
            case "state":
                UserDefaults.standard.set(value, forKey: stateKey)
            case "copy":
                UIPasteboard.general.string = value
            case "share":
                share(value, named: body["name"] ?? "kontur.nc")
            default:
                break
            }
        }

        private func share(_ text: String, named name: String) {
            guard let webView else { return }
            let file = FileManager.default.temporaryDirectory.appendingPathComponent(name)
            do {
                try text.write(to: file, atomically: true, encoding: .utf8)
            } catch {
                return
            }
            let sheet = UIActivityViewController(activityItems: [file], applicationActivities: nil)
            sheet.popoverPresentationController?.sourceView = webView
            sheet.popoverPresentationController?.sourceRect =
                CGRect(x: webView.bounds.midX, y: webView.bounds.midY, width: 1, height: 1)
            webView.window?.rootViewController?.present(sheet, animated: true)
        }

        /// iOS może ubić proces strony w tle: wczytaj ją ponownie z ostatnim szkicem.
        func webViewWebContentProcessDidTerminate(_ webView: WKWebView) {
            load()
        }
    }
}
