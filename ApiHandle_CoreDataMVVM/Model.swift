//
//  Model.swift
//  ApiHandle_CoreDataMVVM
//
//  Created by Mac on 15/11/25.
//

import Foundation


struct ProductData11 : Codable {
    
    var products : [Product]
    var total : Int
    var skip : Int
    var limit : Int
    
}

struct Product : Codable {
    
    var id : Int
    var title : String
    var description : String
    var category : String
    var price : Double
    var discountPercentage : Double
    var rating : Double
    var stock : Int
    var tags : [String]
    var brand : String?
    var sku : String
    var weight : Int
    var dimensions : Dimensions
    var warrantyInformation : String
    var shippingInformation : String
    var availabilityStatus : String
    var reviews : [Reviews]
    var returnPolicy : String
    var minimumOrderQuantity : Int
    var meta : Meta
    var images : [String]?
    var thumbnail : String
    
}

struct Dimensions : Codable {
    
   var width : Double
   var height : Double
   var depth : Double
    
    
}

struct Reviews : Codable {
    
   var rating : Int
   var comment : String
   var date  : String
   var reviewerName : String
   var reviewerEmail : String
    
}

struct Meta : Codable {
    
    var createdAt : String
    var updatedAt : String
    var barcode : String
    var qrCode : String
    
    
}
