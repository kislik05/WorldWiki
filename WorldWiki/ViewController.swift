import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        let service = CountryService()

        service.fetchCountries { result in

            switch result {

            case .success(let countries):
                print("Countries loaded: \(countries.count)")

                for country in countries.prefix(5) {
                    print(country.name)
                }

            case .failure(let error):
                print("Error: \(error.localizedDescription)")
            }
        }
    }
}
