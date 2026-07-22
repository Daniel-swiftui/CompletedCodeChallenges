//  🏔️ MTECH Code Challenge ST14: "SF Symbol Lookup"
//  Concept: Practice modifying SF Symbol images' properties to see the range of options they have for improving your app's visual design.

//  Instructions:
    //  You have an app which displays a variety of SF Symbol icons. Already in place is a picker which chooses which symbol to display.
    //  Add an interface that allows you to change the following properties of SF Symbols:
        //  Scale
        //  Weight (Bold/Not bold)
        //  Rendering mode (Multicolor, Monochromatic, Heirarchical, Palette)
        //  Color/Palette (primary, secondary, and tertiary options)
            //  You can implement this however you like. Some ideas would be: - A ColorPicker, a Picker with hardcoded options, a Switch with 2 color options, etc.
        //  Variable coloring percentage
            //  Notice the variableValue parameter of the Image initalizer below and how it makes half the bars of the rainbow slightly transparent

    //  To see examples of how these options work, download and play with the SF Symbols app: 🔗https://devimages-cdn.apple.com/design/resources/download/SF-Symbols-5.1.dmg

//  ⌺ Black Diamond Challenge:
    //  Add all symbols from the SF Symbols app to your app (you can copy all symbol names by selecting all of them from the "All" category, right click, and copy names)
    //  Replace the Picker to better accommodate the new large list--what would be a better interface to sort through so many choices?
    //  Add an interface that uses the .symbolVariant(_: SymbolVariants) modifier to allow you to switch between available symbol variants

import SwiftUI
import PlaygroundSupport

struct ContentView: View {

    let symbolChoices = [
        "cloud.rainbow.half.fill",
        "apple.terminal.on.rectangle.fill",
        "badge.plus.radiowaves.right",
        "sun.rain.fill"
    ]

    @State private var selectedSymbol = "cloud.rainbow.half.fill"

    @State private var symbolScale: Image.Scale = .medium
    @State private var isBold = false
    @State private var renderMode: SymbolRenderingMode = .multicolor

    @State private var primaryColor: Color = .blue
    @State private var secondaryColor: Color = .red
    @State private var tertiaryColor: Color = .yellow

    @State private var variableValue = 0.5

    var body: some View {
        VStack(spacing: 20) {

            // Symbol Picker
            Picker("Select a Symbol", selection: $selectedSymbol) {
                ForEach(symbolChoices, id: \.self) { symbol in
                    Text(symbol).tag(symbol)
                }
            }
            .pickerStyle(.wheel)
            .frame(height: 120)

            // Symbol Display
            Image(systemName: selectedSymbol,
                  variableValue: variableValue)
                .symbolRenderingMode(renderMode)
                .foregroundStyle(
                    primaryColor,
                    secondaryColor,
                    tertiaryColor
                )
                .imageScale(symbolScale)
                .font(
                    .system(
                        size: 80,
                        weight: isBold ? .bold : .regular
                    )
                )
                .padding()

            Text("Selected Symbol: \(selectedSymbol)")
                .font(.headline)

            // Scale Picker
            Picker("Scale", selection: $symbolScale) {
                Text("Small").tag(Image.Scale.small)
                Text("Medium").tag(Image.Scale.medium)
                Text("Large").tag(Image.Scale.large)
            }
            .pickerStyle(.segmented)

            // Weight Toggle
            Toggle("Bold", isOn: $isBold)

            // Rendering Mode Picker
//            Picker("Rendering Mode", selection: $renderMode) {
//                Text("Multicolor").tag(SymbolRenderingMode.multicolor)
//                Text("Monochrome").tag(SymbolRenderingMode.monochrome)
//                Text("Hierarchical").tag(SymbolRenderingMode.hierarchical)
//                Text("Palette").tag(SymbolRenderingMode.palette)
//            }
//            .pickerStyle(.menu)

            // Colors
            ColorPicker("Primary Color", selection: $primaryColor)
            ColorPicker("Secondary Color", selection: $secondaryColor)
            ColorPicker("Tertiary Color", selection: $tertiaryColor)

            // Variable Coloring
            VStack {
                Text("Variable Value: \(variableValue, specifier: "%.2f")")

                Slider(
                    value: $variableValue,
                    in: 0...1
                )
            }
        }
        .padding()
    }
}

PlaygroundPage.current.setLiveView(ContentView())
PlaygroundPage.current.setLiveView(ContentView())

