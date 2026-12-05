//
//  LocationData.swift
//  FinalExamRyanFranco
//
//  Created by Ryan Franco on 2026-11-30.
//

import Foundation


class LocationData{
    
    var id: Int = 0
    var name: String = ""
    var latitude:Double = 0.0
    var longitude: Double = 0.0
    
    func intiWithData(theRow: Int, theName:String, theLat:Double,theLong:Double){
        
        id = theRow
        name = theName
        latitude = theLat
        longitude = theLong
        
        
    }
    
    
    
    
    
    
}
