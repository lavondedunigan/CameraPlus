//
//  saveImage.swift
//  CameraPlus
//
//  Created by Lavonde Dunigan on 11/18/25.
//
import PhotosUI
import CoreData

func saveImage(_ uiImage: UIImage,
               filter: String?,
               intensity: Double,
               context: NSManagedObjectContext) {

    // 1. Save to Photos app
    UIImageWriteToSavedPhotosAlbum(uiImage, nil, nil, nil)

    // 2. Save to Core Data
    let newPhoto = EditedPhoto(context: context)
    newPhoto.id = UUID()
    newPhoto.createdAt = Date()
    newPhoto.filter = filter
    newPhoto.intensity = intensity
    newPhoto.imageData = uiImage.jpegData(compressionQuality: 0.9)

    do {
        try context.save()
        print("Saved EditedPhoto: \(newPhoto.id)")
    } catch {
        print("Core Data error:", error)
    }
}

