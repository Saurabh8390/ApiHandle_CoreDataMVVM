//
//  ApiManager.swift
//  ApiHandle_CoreDataMVVM
//
//  Created by Mac on 15/11/25.
//

import Foundation
import Alamofire


enum DataError : Error {
    
    case invalidUrl
    case invalidResponse
    case invalidDecoding
    case networking(Error?)
    
}


typealias productCompletionalHandler = (Result<ProductData11,DataError>) -> Void


final class ApiManager {
    
   
    static let shared = ApiManager()
    
    
    func productUrlFetch(completional : @escaping productCompletionalHandler){
        
        guard let url = URL(string: Constant.urlString ) else {
         return
        }
        
        AF.request(url).response { reponsedata in
            
            switch reponsedata.result {
            
              case .success(let data):
                let decodeData = try! JSONDecoder().decode(ProductData11.self, from: data!)
                completional(.success(decodeData))
                
               case .failure(let error):
                completional(.failure(.invalidResponse))
            }
               
            
        }
        
    }
    
    
}



