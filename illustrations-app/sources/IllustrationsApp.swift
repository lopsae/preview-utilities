//
//  illustrations-app
//  Created by Maic Lopez Saenz.
//


import PreviewUtilities
import SwiftUI


@main
struct IllustrationsApp: App {
    var body: some Scene {
        WindowGroup { ContentView() }
    }
}


struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "printer")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("PreviewUtilities")
            Text("Illustrations App")
            .debugGeometry(.size, .alignment(.outerBottom))
            .padding(.bottom, 40)

            VStack.expandingWidth(alignment: .leading, spacing: 12) {
                Text("""
                    The Illustrations App is intended to generate documentation illustrations that \
                    require an app as a drawing mechanism.
                    """)
                Text("""
                    Run the `Illustrations` test plan to generate its illustrations.
                    """)
            }
            .font(.caption)
            .frame(width: 200)

        }
        .padding()
    }
}


#Preview {
    ContentView()
}

