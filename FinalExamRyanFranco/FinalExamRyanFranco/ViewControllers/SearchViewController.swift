//
//  SearchViewController.swift
//  FinalExamRyanFranco
//
//  Created by Ryan Franco on 2026-11-30.
//

import UIKit
import MapKit


class SearchViewController: UIViewController, MKMapViewDelegate{

    @IBOutlet var searchTxtBox: UITextField!
    
    @IBOutlet var theMapView: MKMapView!
    
    let locationManage = CLLocationManager()
    
    let initialLocation = CLLocation(latitude: 43.6426, longitude: -79.3871)
    
    
    let regRadius: CLLocationDistance = 1000
    
    
    @IBAction func searchLocat(_sender: UIButton){
        
        let geo = CLGeocoder()
        
        geo.geocodeAddressString(searchTxtBox.text!){
            (placemarks,error)in
            
            if let location = placemarks?.first?.location{
                
                self.centerMap(location: location)
                
                let dropPin = MKPointAnnotation()
                dropPin.coordinate = location.coordinate
                dropPin.title = self.searchTxtBox.text!
                
                self.theMapView.addAnnotation(dropPin)
                self.theMapView.selectAnnotation(dropPin, animated: true)
                
                
                let data: LocationData = .init()
                
                data.intiWithData(theRow: 0, theName: self.searchTxtBox.text!, theLat: location.coordinate.latitude, theLong: location.coordinate.longitude)
                
                let appDele = UIApplication.shared.delegate as! AppDelegate
                
                if appDele.insertIntoDatabase(location: data){
                    appDele.readDataFromDB()
                }
                
                
                
            }
            
        }
        
    }
    
    func centerMap(location:CLLocation){
        let coordsRegion = MKCoordinateRegion(
            center: location.coordinate, latitudinalMeters: regRadius,longitudinalMeters: regRadius)
            
            
            theMapView.setRegion(coordsRegion, animated: true)
        
    }
    
    
    
    
    
 
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        centerMap(location: initialLocation)
        
        
        
        let dropPin = MKPointAnnotation()
        dropPin.coordinate = initialLocation.coordinate
        dropPin.title = "CN Tower"
        self.theMapView.addAnnotation(dropPin)
        self.theMapView.selectAnnotation(dropPin, animated: true)
        
        


    }
    

 

}
