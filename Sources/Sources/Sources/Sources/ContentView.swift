import SwiftUI

struct ContentView: View {
    @State private var currentIndex = 0
    @State private var selectedOption: Int? = nil
    @State private var showClue = false
    @State private var score = 0
    @State private var isFinished = false

    private let cases = CasesData.allCases

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.14, green: 0.13, blue: 0.12)
                    .ignoresSafeArea()

                if isFinished {
                    summaryView
                } else {
                    caseView(cases[currentIndex])
                }
            }
            .navigationTitle("Архив Ленинакана")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbarBackground(Color(red: 0.18, green: 0.16, blue: 0.15), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
    }

    @ViewBuilder
    private func caseView(_ item: DetectiveCase) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("ДЕЛО №\(item.id) из \(cases.count)")
                        .font(.caption.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color.orange.opacity(0.2))
                        .foregroundColor(.orange)
                        .cornerRadius(6)

                    Spacer()

                    Text("Очки: \(score)")
                        .font(.subheadline.bold())
                        .foregroundColor(.white.opacity(0.85))
                }

                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 12) {
                        Image(systemName: item.iconName)
                            .font(.title2)
                            .foregroundColor(.orange)
                            .frame(width: 44, height: 44)
                            .background(Color.black.opacity(0.35))
                            .cornerRadius(10)

                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.year)
                                .font(.caption)
                                .foregroundColor(.orange)
                            Text(item.locationTitle)
                                .font(.headline)
                                .foregroundColor(.white)
                        }
                    }

                    Text(item.storyContext)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                        .fixedSize(horizontal: false, vertical: true)

                    if showClue {
                        Text(item.clueNote)
                            .font(.footnote.italic())
                            .foregroundColor(.yellow)
                            .padding(10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.yellow.opacity(0.12))
                            .cornerRadius(8)
                    } else {
                        Button {
                            withAnimation { showClue = true }
                        } label: {
                            Label("Осмотреть улику", systemImage: "magnifyingglass")
                                .font(.footnote.bold())
                                .foregroundColor(.orange)
                        }
                    }
                }
                .padding()
                .background(Color(red: 0.21, green: 0.19, blue: 0.18))
                .cornerRadius(14)

                Text(item.question)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.top, 4)

                VStack(spacing: 10) {
                    ForEach(0..<item.options.count, id: \.self) { idx in
                        Button {


uard selectedOption == nil else { return }
                            selectedOption = idx
                            if idx == item.correctIndex {
                                score += showClue ? 10 : 15
                            }
                        } label: {
                            HStack {
                                Text(item.options[idx])
                                    .font(.subheadline)
                                    .multilineTextAlignment(.leading)
                                Spacer()
                                if let selected = selectedOption {
                                    if idx == item.correctIndex {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundColor(.green)
                                    } else if idx == selected {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundColor(.red)
                                    }
                                }
                            }
                            .padding()
                            .foregroundColor(.white)
                            .background(optionBackground(idx: idx, correctIdx: item.correctIndex))
                            .cornerRadius(10)
                        }
                        .disabled(selectedOption != nil)
                    }
                }

                if selectedOption != nil {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Архивная справка")
                            .font(.caption.bold())
                            .foregroundColor(.orange)
                        Text(item.historicalFact)
                            .font(.footnote)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    .padding()
                    .background(Color.black.opacity(0.3))
                    .cornerRadius(12)

                    Button {
                        nextCase()
                    } label: {
                        Text(currentIndex + 1 < cases.count ? "Следующее дело" : "Завершить расследование")
                            .font(.headline)
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange)
                            .cornerRadius(12)
                    }
                    .padding(.top, 4)
                }
            }
            .padding()
        }
    }

    private func optionBackground(idx: Int, correctIdx: Int) -> Color {
        guard let selected = selectedOption else {
            return Color(red: 0.24, green: 0.22, blue: 0.21)
        }
        if idx == correctIdx {
            return Color.green.opacity(0.35)
        }
        if idx == selected {
            return Color.red.opacity(0.35)
        }
        return Color(red: 0.20, green: 0.19, blue: 0.18)
    }

    private func nextCase() {
        if currentIndex + 1 < cases.count {
            currentIndex += 1
            selectedOption = nil
            showClue = false
        } else {
            isFinished = true
        }
    }

    private var summaryView: some View {
        VStack(spacing: 20) {
            Image(systemName: "rosette")
                .font(.system(size: 60))
                .foregroundColor(.orange)

            Text("Расследование завершено!")
                .font(.title2.bold())
                .foregroundColor(.white)

            Text("Вы набрали \(score) из \(cases.count * 15) баллов")
                .font(.headline)
                .foregroundColor(.orange)

            Text("Все архивные дела Ленинакана раскрыты.")
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Button {
                currentI


ndex = 0
                selectedOption = nil
                showClue = false
                score = 0
                isFinished = false
            } label: {
                Text("Пройти заново")
                    .font(.headline)
                    .foregroundColor(.black)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .background(Color.orange)
                    .cornerRadius(12)
            }
        }
        .padding()
    }
} g


import SwiftUI

struct ContentView: View {
    @State private var currentIndex = 0
    @State private var selectedOption: Int? = nil
    @State private var showClue = false
    @State private var score = 0
    @State private var isFinished = false

    private let cases = CasesData.allCases

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 0.14, green: 0.13, blue: 0.12)
                    .ignoresSafeArea()

                if isFinished {
                    summaryView
                } else {
                    caseView(cases[currentIndex])
                }
            }
            .navigationTitle("Архив Ленинакана")
            .navigationBarTitleDisplayMode(.inline)
            .toolbarColorScheme(.dark, for: .navigationBar)
            .toolbarBackground(Color(red: 0.18, green: 0.16, blue: 0.15), for: .navigationBar)
            .toolbarBackground(.visible, for: .navigationBar)
        }
    }

    @ViewBuilder
    private func caseView(_ item: DetectiveCase) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Text("ДЕЛО №\(item.id) из \(cases.count)")
                        .font(.caption.bold())
                        .padding(.horizontal, 10)
                        .padding(.vertical, 5)
                        .background(Color.orange.opacity(0.2))
                        .foregroundColor(.orange)
                        .cornerRadius(6)

                    Spacer()

                    Text("Очки: \(score)")
                        .font(.subheadline.bold())
                        .foregroundColor(.white.opacity(0.85))
                }

                VStack(alignment: .leading, spacing: 10) {
                    HStack(spacing: 12) {
                        Image(systemName: item.iconName)
                            .font(.title2)
                            .foregroundColor(.orange)
                            .frame(width: 44, height: 44)
                            .background(Color.black.opacity(0.35))
                            .cornerRadius(10)

                        VStack(alignment: .leading, spacing: 2) {
                            Text(item.year)
                                .font(.caption)
                                .foregroundColor(.orange)
                            Text(item.locationTitle)
                                .font(.headline)
                                .foregroundColor(.white)
                        }
                    }

                    Text(item.storyContext)
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                        .fixedSize(horizontal: false, vertical: true)

                    if showClue {
                        Text(item.clueNote)
                            .font(.footnote.italic())
                            .foregroundColor(.yellow)
                            .padding(10)
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .background(Color.yellow.opacity(0.12))
                            .cornerRadius(8)
                    } else {
                        Button {
                            withAnimation { showClue = true }
                        } label: {
                            Label("Осмотреть улику", systemImage: "magnifyingglass")
                                .font(.footnote.bold())
                                .foregroundColor(.orange)
                        }
                    }
                }
                .padding()
                .background(Color(red: 0.21, green: 0.19, blue: 0.18))
                .cornerRadius(14)

                Text(item.question)
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.top, 4)

                VStack(spacing: 10) {
                    ForEach(0..<item.options.count, id: \.self) { idx in
                        Button {


uard selectedOption == nil else { return }
                            selectedOption = idx
                            if idx == item.correctIndex {
                                score += showClue ? 10 : 15
                            }
                        } label: {
                            HStack {
                                Text(item.options[idx])
                                    .font(.subheadline)
                                    .multilineTextAlignment(.leading)
                                Spacer()
                                if let selected = selectedOption {
                                    if idx == item.correctIndex {
                                        Image(systemName: "checkmark.circle.fill")
                                            .foregroundColor(.green)
                                    } else if idx == selected {
                                        Image(systemName: "xmark.circle.fill")
                                            .foregroundColor(.red)
                                    }
                                }
                            }
                            .padding()
                            .foregroundColor(.white)
                            .background(optionBackground(idx: idx, correctIdx: item.correctIndex))
                            .cornerRadius(10)
                        }
                        .disabled(selectedOption != nil)
                    }
                }

                if selectedOption != nil {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Архивная справка")
                            .font(.caption.bold())
                            .foregroundColor(.orange)
                        Text(item.historicalFact)
                            .font(.footnote)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    .padding()
                    .background(Color.black.opacity(0.3))
                    .cornerRadius(12)

                    Button {
                        nextCase()
                    } label: {
                        Text(currentIndex + 1 < cases.count ? "Следующее дело" : "Завершить расследование")
                            .font(.headline)
                            .foregroundColor(.black)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.orange)
                            .cornerRadius(12)
                    }
                    .padding(.top, 4)
                }
            }
            .padding()
        }
    }

    private func optionBackground(idx: Int, correctIdx: Int) -> Color {
        guard let selected = selectedOption else {
            return Color(red: 0.24, green: 0.22, blue: 0.21)
        }
        if idx == correctIdx {
            return Color.green.opacity(0.35)
        }
        if idx == selected {
            return Color.red.opacity(0.35)
        }
        return Color(red: 0.20, green: 0.19, blue: 0.18)
    }

    private func nextCase() {
        if currentIndex + 1 < cases.count {
            currentIndex += 1
            selectedOption = nil
            showClue = false
        } else {
            isFinished = true
        }
    }

    private var summaryView: some View {
        VStack(spacing: 20) {
            Image(systemName: "rosette")
                .font(.system(size: 60))
                .foregroundColor(.orange)

            Text("Расследование завершено!")
                .font(.title2.bold())
                .foregroundColor(.white)

            Text("Вы набрали \(score) из \(cases.count * 15) баллов")
                .font(.headline)
                .foregroundColor(.orange)

            Text("Все архивные дела Ленинакана раскрыты.")
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.8))
                .multilineTextAlignment(.center)
                .padding(.horizontal)

            Button {
                currentI


ndex = 0
                selectedOption = nil
                showClue = false
                score = 0
                isFinished = false
            } label: {
                Text("Пройти заново")
                    .font(.headline)
                    .foregroundColor(.black)
                    .padding(.horizontal, 32)
                    .padding(.vertical, 14)
                    .background(Color.orange)
                    .cornerRadius(12)
            }
        }
        .padding()
    }
} 



