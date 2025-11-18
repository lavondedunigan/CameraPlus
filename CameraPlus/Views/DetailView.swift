//
//  DetailView.swift
//  CameraPlus
//
//  Created by Lavonde Dunigan on 11/18/25.
//
import SwiftUI

struct DetailView: View {
    @Environment(\.managedObjectContext) private var context
    @Environment(\.dismiss) private var dismiss

    let photo: EditedPhoto

    var body: some View {
        VStack(spacing: 20) {

            if let img = photo.image {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFit()
                    .cornerRadius(12)
                    .padding()
            }

            VStack(alignment: .leading, spacing: 8) {
                Text("Filter: \(photo.filter ?? "None")")
                Text("Intensity: \(photo.intensity, specifier: "%.2f")")
                Text("Created: \(photo.createdAt.formatted())")
            }
            .font(.headline)
            .padding()

            Spacer()

            Button(role: .destructive) {
                context.delete(photo)
                try? context.save()
                dismiss()
            } label: {
                Label("Delete Photo", systemImage: "trash")
            }
            .padding(.bottom)
        }
        .navigationTitle("Details")
    }
}
