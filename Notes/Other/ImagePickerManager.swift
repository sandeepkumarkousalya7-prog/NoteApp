//
//  ImagePickerManager.swift
//  Notes
//
//  Created by vikash kumar on 27/09/25.
//


import SwiftUI
import UIKit
import PhotosUI

class ImagePickerManager: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate, PHPickerViewControllerDelegate {
    static let shared = ImagePickerManager()

    private var onImagePicked: ((UIImage?) -> Void)?
    private var onMultiplePicked: (([UIImage]) -> Void)?

    func pickPhotoFromCamera(completion: @escaping (UIImage?) -> Void) {
        guard UIImagePickerController.isSourceTypeAvailable(.camera) else { return }
        self.onImagePicked = completion

        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.delegate = self

        present(picker)
    }

    func pickPhotoFromGallery(limit: Int, completion: @escaping ([UIImage]) -> Void) {
        var config = PHPickerConfiguration()
        config.selectionLimit = limit
        config.filter = .images

        let picker = PHPickerViewController(configuration: config)
        picker.delegate = self
        self.onMultiplePicked = completion

        present(picker)
    }

    func present(_ controller: UIViewController) {
        if let scene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
           let root = scene.windows.first?.rootViewController {
            root.present(controller, animated: true)
        }
    }

    // MARK: - Camera
    func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        picker.dismiss(animated: true)
        let image = info[.originalImage] as? UIImage
        onImagePicked?(image)
    }

    // MARK: - Gallery
    func picker(_ picker: PHPickerViewController, didFinishPicking results: [PHPickerResult]) {
        picker.dismiss(animated: true)
        let imageItems = results.map { $0.itemProvider }
        var uiImages: [UIImage] = []

        let dispatchGroup = DispatchGroup()

        for item in imageItems {
            if item.canLoadObject(ofClass: UIImage.self) {
                dispatchGroup.enter()
                item.loadObject(ofClass: UIImage.self) { object, error in
                    if let image = object as? UIImage {
                        uiImages.append(image)
                    }
                    dispatchGroup.leave()
                }
            }
        }

        dispatchGroup.notify(queue: .main) {
            self.onMultiplePicked?(uiImages)
        }
    }
}
