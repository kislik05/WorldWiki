import UIKit

class DetailViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var flagLabel: UILabel!
    @IBOutlet private weak var nameLabel: UILabel!
    @IBOutlet private weak var capitalLabel: UILabel!
    @IBOutlet private weak var regionLabel: UILabel!
    @IBOutlet private weak var populationLabel: UILabel!
    @IBOutlet private weak var currencyLabel: UILabel!
    @IBOutlet private weak var languagesLabel: UILabel!
    @IBOutlet private weak var codeLabel: UILabel!

    // MARK: - Properties

    var country: Country?

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        displayCountry()
    }

    // MARK: - Display Country

    private func displayCountry() {
        guard let country = country else { return }

        title = country.name

        flagLabel.text = country.flag
        nameLabel.text = country.name
        capitalLabel.text = "Capital: \(country.capital ?? "No capital")"
        regionLabel.text = "Region: \(country.region)"
        populationLabel.text = "Population: \(country.population.formatted())"
        codeLabel.text = "Country code: \(country.alpha2Code)"

        let currencies = country.currencies?
            .map { "\($0.name) (\($0.code))" }
            .joined(separator: ", ") ?? "No information"

        currencyLabel.text = "Currency: \(currencies)"

        let languages = country.languages?
            .map { $0.name }
            .joined(separator: ", ") ?? "No information"

        languagesLabel.text = "Languages: \(languages)"
    }
}
