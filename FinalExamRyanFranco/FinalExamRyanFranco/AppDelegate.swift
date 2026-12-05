//
//  AppDelegate.swift
//  FinalExamRyanFranco
//
//  Created by Ryan Franco on 2026-11-30.
//

import UIKit
import SQLite3


@main
class AppDelegate: UIResponder, UIApplicationDelegate {
    
    
    
    var databaseName : String = "location.db"
    var databasePath: String = ""
    
    var locations: [LocationData] = []
    
    func checkAndCreateDatabase(){
        
        var worked = true
        
        let fileManage = FileManager.default
        
        worked = fileManage.fileExists(atPath: databasePath)
        
        
        if worked {return}
        
        
        let databasePathFromApp = (Bundle.main.resourcePath?.appending("/" + databaseName))!
        
        try? fileManage.copyItem(atPath: databasePathFromApp, toPath: databasePath)
        
    }
    
    
    
    func insertIntoDatabase(location: LocationData) -> Bool{
        
        var db: OpaquePointer? = nil
        var returnCode: Bool = true
        
        if sqlite3_open(databasePath, &db) == SQLITE_OK{
            
            var insertStatement: OpaquePointer? = nil
            var insertStatementString: String = "insert into locations values(NULL, ?, ?, ?)"
            
            if sqlite3_prepare_v2(db,insertStatementString, -1, &insertStatement, nil) == SQLITE_OK {
                
                let nameStr = location.name as NSString
                
                sqlite3_bind_text(insertStatement, 1, nameStr.utf8String, -1, nil)
                
                
                sqlite3_bind_double(insertStatement, 2, location.latitude)
                
                
                sqlite3_bind_double(insertStatement, 3, location.longitude)
                
                if sqlite3_step(insertStatement) == SQLITE_DONE {
                    print("inserted")
                } else {
                    returnCode = false
                }
                
            } else {
                print("insert invalid")
                returnCode = false
            }
            
            sqlite3_finalize(insertStatement)
            
        } else {
            returnCode = false
        }
        
        sqlite3_close(db)
        
        return returnCode
    }
    
    
    func readDataFromDB(){
        locations.removeAll()
        
        var db: OpaquePointer? = nil
        
        if sqlite3_open(databasePath, &db) == SQLITE_OK{
            
            print("database is open  \(databasePath)")
            
            
            var queryStatement: OpaquePointer? = nil
            
            var queryStatementString: String = "select * from locations"
            
            
            if sqlite3_prepare_v2(db, queryStatementString, -1, &queryStatement, nil) == SQLITE_OK {
                
                while sqlite3_step(queryStatement) == SQLITE_ROW {
                    
                    let id: Int = Int(sqlite3_column_int(queryStatement,0))
                    
                    let cname = sqlite3_column_text(queryStatement, 1)
                    
                    
                    let name = String(cString: cname!)
                    
                    
                    let latitude = sqlite3_column_double(queryStatement, 2)
                    
                    let longitude = sqlite3_column_double(queryStatement, 3)
                    
                    let data : LocationData = .init()
                    
                    data.intiWithData(theRow: id, theName: name, theLat: latitude, theLong: longitude)
                    
                    
                    locations.append(data)
                    
                    print("query results")
                    print("\(id) |  \(name) |  \(latitude) |   \(longitude)")
                    
                }
            }else{
                print("select is invalid")
                
            }
            sqlite3_finalize(queryStatement)
            
            
        }else{
            print("cannot open the database")
            
            
        }
        
        sqlite3_close(db)
    }
    
    
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
        
        let docPath = NSSearchPathForDirectoriesInDomains(.documentDirectory, .userDomainMask, true)
        
        
        let docDir = docPath[0]
        
        databasePath = docDir.appending("/" + databaseName)
        
        
        checkAndCreateDatabase()
        readDataFromDB()
        
        
        
        
        return true
    }
    
    
    
    
    
    // MARK: UISceneSession Lifecycle
    
    func application(_ application: UIApplication, configurationForConnecting connectingSceneSession: UISceneSession, options: UIScene.ConnectionOptions) -> UISceneConfiguration {
        // Called when a new scene session is being created.
        // Use this method to select a configuration to create the new scene with.
        return UISceneConfiguration(name: "Default Configuration", sessionRole: connectingSceneSession.role)
    }
    
    func application(_ application: UIApplication, didDiscardSceneSessions sceneSessions: Set<UISceneSession>) {
        // Called when the user discards a scene session.
        // If any sessions were discarded while the application was not running, this will be called shortly after application:didFinishLaunchingWithOptions.
        // Use this method to release any resources that were specific to the discarded scenes, as they will not return.
    }
    
}
    
