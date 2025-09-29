//
//  AddNoteView.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import SwiftUI

struct AddNoteView: View {
    
    @Environment(\.presentationMode) var presentation
    @Environment(\.modelContext) var context
    @EnvironmentObject var nvrouter: NavRouter
    @StateObject var addNoteVM: AddNoteViewModel = AddNoteViewModel()
    

    var body: some View {
        ScrollView {
            VStack(spacing: 15) {
                txtFieldViews
                imageOptionView
                
                if addNoteVM.images.count > 0 {
                    imageCollectionView
                }
                
                saveButtonView
                    .padding(.top, 18)
            }
            .padding()
        }
        .background(Color(.app).opacity(0.2))
        .onAppear {
            addNoteVM.setContext(context)
        }
        .navigationTitle("Add Note")
    }
}

extension AddNoteView {
    
    var txtFieldViews: some View {
        VStack(spacing: 20) {
            VStack {
                TextField("Note Title", text: $addNoteVM.title)
                    .textFieldStyle(DefaultTextFieldStyle())
                    .padding(.leading, 6)

                Divider()
            }
            .padding(.leading, 0)

            
            ZStack(alignment: .topLeading) {
                
                TextEditor(text: $addNoteVM.description)
                    .frame(height: 200)
                    .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.gray))
                    .scrollContentBackground(.hidden) // Hide the default background
                    .scrollIndicators(.visible)
                    .background(Color.clear)
                
                if addNoteVM.description.isEmpty {
                    Text("Note Description")
                        .foregroundColor(.gray).opacity(0.6)
                        .fontWeight(.regular)
                        .padding(.top, 10)
                        .padding(.leading, 8)
                        .allowsHitTesting(false) // Prevents placeholder from intercepting taps
                }
            }
        }
    }
    
    var imageOptionView: some View {
        HStack {
            Button("Gallery") { addNoteVM.pickImages() }
                .buttonStyle(.borderedProminent)
            Button("Camera") { addNoteVM.captureImage() }
                .buttonStyle(.borderedProminent)
        }
    }
    
    var imageCollectionView: some View {
        ScrollView(.horizontal) {
            HStack {
                ForEach(addNoteVM.images.indices, id: \.self) { index in
                    ZStack(alignment: .topTrailing) {
                        Image(uiImage: addNoteVM.images[index])
                            .resizable()
                            .frame(width: 100, height: 100)
                            .cornerRadius(8)
                            .clipped()
                        
                        Button(action: {
                            addNoteVM.images.remove(at: index)
                        }) {
                            Image(systemName: "xmark.circle.fill")
                                .foregroundColor(.white)
                                .background(Color.red.opacity(0.6))
                                .clipShape(Circle())
                        }
                        .offset(x: 5, y: -5)
                    }
                    .frame(width: 100, height: 100)
                }
            }
            .padding(.vertical)
            .padding(.trailing, 5)
        }

    }
    
    var saveButtonView: some View {
        Button("Save Note") {
            if addNoteVM.saveNote() {
                nvrouter.pop()
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.blue)
        .foregroundColor(.white)
        .cornerRadius(10)
    }
}

#Preview {
    AddNoteView()
}
