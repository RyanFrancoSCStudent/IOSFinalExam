//
//  LocationTableViewController.swift
//  FinalExamRyanFranco
//
//  Created by Ryan Franco on 2026-12-01.
//

import UIKit

class LocationTableViewController: UITableViewController {


    
    let appDelegate = UIApplication.shared.delegate as! AppDelegate
    
    
    override func viewDidLoad() {
        super.viewDidLoad()

       
    }

    override func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        return 80
    }

    override func numberOfSections(in tableView: UITableView) -> Int {
     
        
        return 1
    }

    override func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return appDelegate.locations.count
    }

    
    override func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        let cell = tableView.dequeueReusableCell(withIdentifier: "LocationCell", for: indexPath) as! LocationCell

        let data = appDelegate.locations[indexPath.row]

        cell.lblName.text = data.name
        cell.lblID.text = String(data.id)

        
        return cell
    }
    
    override func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        if let splitView = self.splitViewController{
            
            
            
            
            let controller = splitView.viewControllers
            
            let detailsViewController = controller[1] as! LocationDetailViewController
            
            detailsViewController.updateLoco(location: appDelegate.locations[indexPath.row])
        }
    }
    
    
    
    

}
