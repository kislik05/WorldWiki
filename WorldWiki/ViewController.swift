import UIKit

class ViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var tableView: UITableView!

    // MARK: - Properties

    private let countryService = CountryService()
    private var countries: [Country] = []

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.dataSource = self

        loadCountries()
    }

    // MARK: - Networking

    private func loadCountries() {
        countryService.fetchCountries { [weak self] result in

            DispatchQueue.main.async {
                guard let self = self else { return }

                switch result {

                case .success(let countries):
                    self.countries = countries
                    self.tableView.reloadData()

                    print("Countries loaded: \(countries.count)")

                case .failure(let error):
                    print("Error: \(error.localizedDescription)")
                }
            }
        }
    }
}

// MARK: - UITableViewDataSource

extension ViewController: UITableViewDataSource {

    func tableView(
        _ tableView: UITableView,
        numberOfRowsInSection section: Int
    ) -> Int {
        return countries.count
    }

    func tableView(
        _ tableView: UITableView,
        cellForRowAt indexPath: IndexPath
    ) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: "CountryCell",
            for: indexPath
        ) as? CountryTableViewCell else {
            return UITableViewCell()
        }

        let country = countries[indexPath.row]

        cell.configure(with: country)

        return cell
    }
}
