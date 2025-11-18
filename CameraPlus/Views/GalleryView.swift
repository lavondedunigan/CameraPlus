//
//  GalleryView.swift
//  CameraPlus
//
//  Created by Lavonde Dunigan on 11/18/25.
//
import SwiftUI
import CoreData

struct GalleryView: View {
    @FetchRequest(
        sortDescriptors: [NSSortDescriptor(keyPath: \EditedPhoto.createdAt, ascending: false)]
    ) var photos: FetchedResults<EditedPhoto>

    @Environment(\.managedObjectContext) private var context

    private let columns = [
        GridItem(.flexible(), spacing: 8),
        GridItem(.flexible(), spacing: 8),
        GridItem(.flexible(), spacing: 8)
    ]

    var body: some View {
        ScrollView {
            if photos.isEmpty {
                VStack(spacing: 12) {
                    Image(systemName: "photo.on.rectangle")
                        .font(.system(size: 50))
                        .foregroundColor(.secondary)
                    Text("No edited photos yet").foregroundColor(.secondary)
                }
                .padding(.top, 100)
            } else {
                LazyVGrid(columns: columns, spacing: 8) {
                    ForEach(photos) { photo in
                        if let img = photo.image {
                            NavigationLink {
                                DetailView(photo: photo)
                            } label: {
                                Image(uiImage: img)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 110, height: 110)
                                    .clipped()
                                    .cornerRadius(8)
                            }
                        }
                    }
                }
                .padding()
            }
        }
        .navigationTitle("Gallery")
    }
}
