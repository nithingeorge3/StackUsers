//
//  ImageLoaderError.swift
//  StackUsers
//
//  Created by Nitin George on 25/10/2025.
//


import UIKit

//laler we can create spm or seperate xcode extension ImagesKit
enum ImageLoaderError: Error { case badStatus, badData }

protocol ImageLoaderType {
    func image(for url: URL) async throws -> UIImage
}

final class ImageLoader: ImageLoaderType {
    static let shared = ImageLoader()

    private let cache = NSCache<NSURL, UIImage>()
    private let session: URLSession

    private init() {
        let cfg = URLSessionConfiguration.default
        cfg.requestCachePolicy = .useProtocolCachePolicy
        cfg.urlCache = .shared
        session = URLSession(configuration: cfg)

        cache.countLimit = 300   
        cache.totalCostLimit = 50 * 1024 * 1024
    }

    func image(for url: URL) async throws -> UIImage {
        let key = url as NSURL
        if let cached = cache.object(forKey: key) { return cached }

        let (data, resp) = try await session.data(from: url)
        guard let http = resp as? HTTPURLResponse, 200..<300 ~= http.statusCode else { throw ImageLoaderError.badStatus }
        guard let img = UIImage(data: data) else { throw ImageLoaderError.badData }

        cache.setObject(img, forKey: key, cost: data.count)
        return img
    }
}
