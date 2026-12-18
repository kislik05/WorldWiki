import UIKit

class ViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var searchBar: UISearchBar!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!

    // MARK: - Properties

    private let countryService = CountryService()
    private var countries: [Country] = []
    private var filteredCountries: [Country] = []

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        tableView.dataSource = self
        tableView.delegate = self
        searchBar.delegate = self

        loadCountries()
    }

    // MARK: - Loading State

    private func showLoading() {
        activityIndicator.startAnimating()
        tableView.isHidden = true
    }

    private func hideLoading() {
        activityIndicator.stopAnimating()
        tableView.isHidden = false
    }

    // MARK: - Error State

    private func showError(_ message: String) {
        let alert = UIAlertController(
            title: "Loading Error",
            message: message,
            preferredStyle: .alert
        )

        alert.addAction(UIAlertAction(
            title: "Try Again",
            style: .default
        ) { [weak self] _ in
            self?.loadCountries()
        })

        present(alert, animated: true)
    }

    // MARK: - Networking

    private func loadCountries() {
        showLoading()

        countryService.fetchCountries { [weak self] result in

            DispatchQueue.main.async {
                guard let self = self else { return }
                self.hideLoading()

                switch result {

                case .success(let countries):
                    self.countries = countries
                    self.filteredCountries = countries
                    self.tableView.reloadData()

                    print("Countries loaded: \(countries.count)")

                case .failure(let error):
                    self.showError("Unable to load countries")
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
        return filteredCountries.count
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

        let country = filteredCountries[indexPath.row]

        cell.configure(with: country)

        return cell
    }
}

// MARK: - UISearchBarDelegate

extension ViewController: UISearchBarDelegate {

    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        let query = searchText.trimmingCharacters(in: .whitespacesAndNewlines)

        if query.isEmpty {
            filteredCountries = countries
        } else {
            filteredCountries = countries.filter { country in
                let nameMatches = country.name.localizedCaseInsensitiveContains(query)
                let capitalMatches = (country.capital ?? "").localizedCaseInsensitiveContains(query)
                let regionMatches = country.region.localizedCaseInsensitiveContains(query)

                return nameMatches || capitalMatches || regionMatches
            }
        }

        tableView.reloadData()
    }

    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
}

// MARK: - UITableViewDelegate

extension ViewController: UITableViewDelegate {

    func tableView(
        _ tableView: UITableView,
        didSelectRowAt indexPath: IndexPath
    ) {
        let selectedCountry = filteredCountries[indexPath.row]

        guard let detailVC = storyboard?.instantiateViewController(
            withIdentifier: "CountryDetailViewController"
        ) as? DetailViewController else {
            return
        }

        detailVC.country = selectedCountry

        navigationController?.pushViewController(
            detailVC,
            animated: true
        )

        tableView.deselectRow(at: indexPath, animated: true)
    }
}
