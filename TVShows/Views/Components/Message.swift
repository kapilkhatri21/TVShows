import SwiftUI

struct Message: View {
    let icon: String, text: String
    var action: (String, () -> Void)? = nil
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: icon).font(.largeTitle).foregroundStyle(.secondary)
            Text(text).multilineTextAlignment(.center)
            if let action { Button(action.0, action: action.1).buttonStyle(.borderedProminent) }
        }.padding().frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
