//
//  LocationDetailViewController.swift
//  FinalExamRyanFranco
//
//  Created by Ryan Franco on 2026-12-01.
//

import UIKit
import MapKit

class LocationDetailViewController: UIViewController, MKMapViewDelegate {

    
    @IBOutlet var lblID: UILabel!
    
    @IBOutlet var lblName: UILabel!
    
    @IBOutlet var lblLatitude: UILabel!
    
    @IBOutlet var lblLongittude: UILabel!
    
    @IBOutlet var theMapView: MKMapView!
    

    
    let regRadius: CLLocationDistance = 1000
    
    func updateLoco(location: LocationData)
    
    {
        
        lblID.text = String(location.id)
        lblName.text = location.name
        lblLatitude.text = String(location.latitude)
        lblLongittude.text = String(location.longitude)
        
        
        let maplocation = CLLocation(latitude: location.latitude, longitude: location.longitude)
        
        centerMap(location: maplocation)
        
        let dropPin = MKPointAnnotation()
        dropPin.coordinate = maplocation.coordinate
        dropPin.title = location.name
        
        
        theMapView.addAnnotation(dropPin)
        theMapView.selectAnnotation(dropPin, animated: true)
        
        
    }
    
    
    func centerMap(location: CLLocation){
        
        let coordsRegion = MKCoordinateRegion(
            
            center: location.coordinate,
            latitudinalMeters:  regRadius,
            longitudinalMeters: regRadius
            
        )
        
        theMapView.setRegion(coordsRegion, animated: true)
        
    }
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
    }
    

  

}
