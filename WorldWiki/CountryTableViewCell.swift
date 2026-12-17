
import UIKit

class CountryTableViewCell: UITableViewCell {

    // MARK: - Outlets

    @IBOutlet private weak var flagLabel: UILabel!
    @IBOutlet private weak var countryNameLabel: UILabel!
    @IBOutlet private weak var detailsLabel: UILabel!

    // MARK: - Configuration

    func configure(with country: Country) {
        flagLabel.text = country.flag
        countryNameLabel.text = country.name

        let capital = country.capital ?? "No capital"

        detailsLabel.text = "\(country.region) · \(capital)"
    }
}
