//
//  ViewController.swift
//  Weather_App
//
//  Created by Aya Hussien on 13/11/2025.
//

import UIKit
import Alamofire

class MainVC: UIViewController {
    
    
    
    
    @IBOutlet weak var loaderActivityIndicator: UIActivityIndicatorView!
    @IBOutlet weak var editButton: UIButton!
    
    @IBOutlet weak var cityNameLabel: UILabel!
    @IBOutlet weak var tempLabel: UILabel!
    @IBOutlet weak var pressureLabel: UILabel!
    
    @IBOutlet weak var humidityLabel: UILabel!
    
    
    
    var cityId = "108410"
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        editButton.layer.cornerRadius = 18
        NotificationCenter.default.addObserver(self, selector: #selector(cityChanged), name: NSNotification.Name(rawValue: "cityValueChanged"), object: nil)
        
        
        getCityWeatherInfo()
        
    }
    
    
    func getCityWeatherInfo(){
        
        
        let params = ["id":cityId,"appid":"34c0e24497e126ff0ba51d31454c5a7c"]
       // loaderActivityIndicator.isHidden = false
        loaderActivityIndicator.startAnimating()
        
        AF.request("https://api.openweathermap.org/data/2.5/weather", parameters: params, encoder: URLEncodedFormParameterEncoder.default).responseJSON { response in
            if let result = response.value{
                let JsonDictionary = result as! NSDictionary
                let main = JsonDictionary["main"] as! NSDictionary
                var temp = main["temp"] as! Double
                temp = temp - 272.15
                temp = Double(round(1000 * temp)/1000)
                
                var pressure = main["pressure"] as! Int
                var humidity = main["humidity"] as! Double

           
                
                
        
                self.loaderActivityIndicator.stopAnimating()
              //  self.loaderActivityIndicator.isHidden = true
                self.tempLabel.text = "\(temp)°"
                
                self.pressureLabel.text = "\(pressure)"
                
                self.humidityLabel.text = "\(humidity)"
            }
        }
        
    }
    
    @objc func cityChanged(notification:Notification){
        if let city = notification.userInfo?["city"] as? City{
            cityNameLabel.text = city.name
            cityId = city.id
            
            getCityWeatherInfo()
            
        }
    }
    
    
}

