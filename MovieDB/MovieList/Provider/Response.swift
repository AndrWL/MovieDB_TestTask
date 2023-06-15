//
//  Result.swift
//  MovieDB
//
//  Created by Developer on 13.02.2023.
//

import Foundation

typealias Response<T: Decodable> = (Result<T>) -> ()

enum Result<T> {
    case success(T)
    case error(String)
}
