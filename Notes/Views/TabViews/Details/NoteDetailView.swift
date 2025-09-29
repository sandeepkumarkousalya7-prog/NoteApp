import SwiftUI

struct NoteDetailView: View {
    let note: Note

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 10) {
                Text(note.title)
                    .font(.title)
                    .bold()

                Text(note.descriptionText)
                    .font(.body)

                ForEach(note.photoPaths, id: \.self) { path in
                    if let img = UIImage(contentsOfFile: path) {
                        Image(uiImage: img)
                            .resizable()
                            .scaledToFit()
                            .cornerRadius(10)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Details")
    }
}
