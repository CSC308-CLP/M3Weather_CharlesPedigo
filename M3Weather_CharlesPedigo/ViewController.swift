//
//  ViewController.swift
//  M3Weather_CharlesPedigo
//
//  Created by Pedigo, Charles L. on 2/5/26.
//

import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var weatherImage: UIImageView!
    @IBOutlet weak var weatherLabel: UILabel!
    @IBOutlet weak var temperatureLabel: UILabel!
    @IBOutlet weak var weatherDescription: UILabel!
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let weather = "Snowy"
        let temperature = 80
        
//        if weather == "Sunny" {
//            weatherImage.image = UIImage(named: "sunny")
//        }else if weather == "Cloudy" {
//            weatherImage.image = UIImage(named: "cloudy")
//        }else if weather == "Rainy" {
//            weatherImage.image = UIImage(named: "rainy")
//        }else if weather == "Snowy" {
//            weatherImage.image = UIImage(named: "snowy")
//        }else {
//            weatherImage.image = UIImage(named: "weather")
//        }
        
        switch weather {
        case "Sunny":
            weatherImage.image = UIImage(named: "sunny")
        case "Cloudy":
            weatherImage.image = UIImage(named: "cloudy")
        case "Rainy":
            weatherImage.image = UIImage(named: "rainy")
        case "Snowy":
            weatherImage.image = UIImage(named: "snowy")
        default:
            weatherImage.image = UIImage(named: "weather")
        }
        
        weatherLabel.text = weather
        temperatureLabel.text = String("\(temperature)°F") //String Interpolation"\()"
        
//        if temperature < 20 {
//            weatherDescription.text = "Extreme cold"
//        }else if temperature < 50 {
//            weatherDescription.text = "It's cold outside!"
//        }else if temperature < 69 {
//            weatherDescription.text = "Cool and mild!"
//        }else if temperature < 86 {
//            weatherDescription.text = "Warm!"
//        }else {
//            weatherDescription.text = "Heat alert!"
//        }
        
        switch temperature {
        case ..<20:
            weatherDescription.text = "Extreme cold"
        case 20..<50:
            weatherDescription.text = "It's cold outside!"
        case 50..<69:
            weatherDescription.text = "Cool and mild!"
        case 69..<86:
            weatherDescription.text = "Warm!"
        default:
            weatherDescription.text = "Heat alert!"
        }
        
    }


}

