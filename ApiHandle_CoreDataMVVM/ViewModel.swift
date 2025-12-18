//
//  ViewModel.swift
//  ApiHandle_CoreDataMVVM
//
//  Created by Mac on 15/11/25.
//

import Foundation


final class productViewModel {
    
    var proArray : [Product] = []
    var eventHandler : ((Event)->Void)?
    
    
    func productFetch(){
        
        ApiManager.shared.productUrlFetch { result in
            
            switch result{
                
                case .success(let data):
                self.proArray.append(contentsOf: data.products)
                self.eventHandler?(.loaded)
                
                
               case .failure(let error):
                self.eventHandler?(.error(error))
                
            }
            
            
            
            
        }
        
        
    }
    
    
    
    
    
}



extension productViewModel {
    
    enum Event : Error {
        
        case loading
        case stoploading
        case loaded
        case error(Error)
        
        
    }
    
}
