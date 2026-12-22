import SwiftUI
import AppKit

struct TranscriptPopupView: View {
    let text: String
    let onCopy: () -> Void
    let onClose: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text("Cheeto transcript")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(.secondary)
                Spacer()
                Button(action: onClose) {
                    Image(systemName: "xmark")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundStyle(.secondary)
                }
                .buttonStyle(.plain)
            }
            Text(text)
                .font(.system(size: 13))
                .foregroundStyle(.primary)
                .lineLimit(4)
                .frame(maxWidth: .infinity, alignment: .leading)
            HStack {
                Spacer()
                Button("Copy", action: onCopy)
                    .buttonStyle(.borderedProminent)
                    .controlSize(.small)
            }
        }
        .padding(14)
        .frame(width: 360, height: 180, alignment: .topLeading)
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(Color.white.opacity(0.18), lineWidth: 1)
        )
    }
}

final class TranscriptPopupController {
    static let shared = TranscriptPopupController()
    private var panel: NSPanel?

    func show(text: String) {
        let trimmed = text.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }
        DispatchQueue.main.async {
            let view = TranscriptPopupView(text: trimmed, onCopy: { [weak self] in
                NSPasteboard.general.clearContents()
                NSPasteboard.general.setString(trimmed, forType: .string)
                self?.hide()
            }, onClose: { [weak self] in
                self?.hide()
            })
            let hosting = NSHostingView(rootView: view)
            let panel = self.panel ?? {
                let p = NSPanel(contentRect: NSRect(x: 0, y: 0, width: 360, height: 180),
                                styleMask: [.borderless, .nonactivatingPanel],
                                backing: .buffered, defer: false)
                p.isFloatingPanel = true
                p.level = .floating
                p.collectionBehavior = [.canJoinAllSpaces, .fullScreenAuxiliary]
                p.backgroundColor = .clear
                p.isOpaque = false
                p.hasShadow = true
                return p
            }()
            panel.contentView = hosting
            self.panel = panel
            if let screen = NSScreen.main {
                let frame = screen.visibleFrame
                panel.setFrame(NSRect(x: frame.maxX - 380, y: frame.minY + 20, width: 360, height: 180), display: true)
            }
            panel.orderFrontRegardless()
            DispatchQueue.main.asyncAfter(deadline: .now() + 12) { [weak self] in
                self?.hide()
            }
        }
    }

    func hide() {
        DispatchQueue.main.async {
            self.panel?.orderOut(nil)
        }
    }
}
