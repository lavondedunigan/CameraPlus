//
//  EditedPhoto.swift
//  CameraPlus
//
//  Created by Lavonde Dunigan on 11/18/25.
//
import Foundation
import CoreData
import UIKit

@objc(EditedPhoto)
public class EditedPhoto: NSManagedObject {

    // Convenience initializer
    convenience init(
        context: NSManagedObjectContext,
        id: UUID = UUID(),
        createdAt: Date = Date(),
        filter: String? = nil,
        intensity: Double = 0.0,
        imageData: Data? = nil
    ) {
        // Ensure the entity exists in the model
        let entityName = "EditedPhoto"
        guard let entity = NSEntityDescription.entity(forEntityName: entityName, in: context) else {
            fatalError("Unable to find entity \(entityName) in managed object model")
        }

        self.init(entity: entity, insertInto: context)
        self.id = id
        self.createdAt = createdAt
        self.filter = filter
        self.intensity = intensity
        self.imageData = imageData
    }
}

// MARK: - Core Data Properties
 extension EditedPhoto: Identifiable {
     public var identifier: UUID { id }

    @nonobjc class func fetchRequest() -> NSFetchRequest<EditedPhoto> {
        return NSFetchRequest<EditedPhoto>(entityName: "EditedPhoto")
    }

    @NSManaged public var id: UUID
    @NSManaged public var createdAt: Date
    @NSManaged public var filter: String?
    @NSManaged public var intensity: Double
    @NSManaged public var imageData: Data?
}

// MARK: - Helpers
public extension EditedPhoto {
    /// Convenience computed property to get/set UIImage
    var image: UIImage? {
        get {
            guard let d = imageData else { return nil }
            return UIImage(data: d)
        }
        set {
            imageData = newValue?.jpegData(compressionQuality: 0.9)
        }
    }
}

