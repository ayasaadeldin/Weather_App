//
//  ChangeCityVC.swift
//  Weather_App
//
//  Created by Aya Hussien on 14/11/2025.
//

import UIKit

class ChangeCityVC: UIViewController {
    
    
    var citiesArray = [City(name: "الرياض", id: "108410"),
                       City(name: "الدمام", id: "110336"),
                       City(name: "جدة", id: "105343"),
                       City(name: "مكة", id: "104514")]
    
    
   var selectedCity: City?

    @IBOutlet weak var citiesPickerView: UIPickerView!
    override func viewDidLoad() {
        super.viewDidLoad()
        citiesPickerView.delegate = self
        citiesPickerView.dataSource = self
    }
    
    
    @IBAction func editCityButtonClicked(_ sender: UIButton) {
        
        if let city = selectedCity{
            NotificationCenter.default.post(name: NSNotification.Name(rawValue: "cityValueChanged"), object: nil,userInfo: ["city":city])
            
            
              self  .dismiss(animated: true,completion: nil)
        }
    }
    
    

}


extension ChangeCityVC: UIPickerViewDelegate,UIPickerViewDataSource{
    func numberOfComponents(in pickerView: UIPickerView) -> Int {
       
        return 1
    }
    
    func pickerView(_ pickerView: UIPickerView, numberOfRowsInComponent component: Int) -> Int {
        
        return citiesArray.count
    }
    
    func pickerView(_ pickerView: UIPickerView, titleForRow row: Int, forComponent component: Int) -> String? {
        return citiesArray[row].name
    }
    
    func pickerView(_ pickerView: UIPickerView, didSelectRow row: Int, inComponent component: Int) {
        selectedCity = citiesArray[row]
    }
  
}
