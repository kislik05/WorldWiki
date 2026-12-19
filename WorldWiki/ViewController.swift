import UIKit
import Toast

class ViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var tableView: UITableView!
    @IBOutlet private weak var searchBar: UISearchBar!
    @IBOutlet private weak var activityIndicator: UIActivityIndicatorView!

    // MARK: - Properties

    private let countryService = CountryService()
    private var countries: [Country] = []
    private var filteredCountries: [Country] = []
    private var selectedRegion: String?
    private var sortByPopulation = false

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
                    self.tableView.isHidden = false
                    self.applyFilters()

                    print("Countries loaded: \(countries.count)")

                case .failure(let error):
                    self.showError("Unable to load countries")
                    print("Error: \(error.localizedDescription)")
                }
            }
        }
    }

    // MARK: - Filter Screen

    @IBAction private func filterButtonTapped(_ sender: UIBarButtonItem) {
        guard let filterVC = storyboard?.instantiateViewController(
            withIdentifier: "FilterViewController"
        ) as? FilterViewController else {
            return
        }

        filterVC.regions = Array(Set(countries.map { $0.region })).sorted()
        filterVC.selectedRegion = selectedRegion
        filterVC.sortByPopulation = sortByPopulation
        filterVC.delegate = self

        present(filterVC, animated: true)
    }

    // MARK: - Apply Filters

    private func applyFilters() {
        var result = countries

        // Filter by region
        if let selectedRegion = selectedRegion {
            result = result.filter { $0.region == selectedRegion }
        }

        // Filter by search text
        let query = searchBar.text?
            .trimmingCharacters(in: .whitespacesAndNewlines) ?? ""

        if !query.isEmpty {
            result = result.filter { country in
                let nameMatches = country.name.localizedCaseInsensitiveContains(query)
                let capitalMatches = (country.capital ?? "").localizedCaseInsensitiveContains(query)
                let regionMatches = country.region.localizedCaseInsensitiveContains(query)

                return nameMatches || capitalMatches || regionMatches
            }
        }

        // Sort results
        if sortByPopulation {
            result.sort { $0.population > $1.population }
        } else {
            result.sort { $0.name < $1.name }
        }

        filteredCountries = result
        tableView.reloadData()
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
        applyFilters()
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

// MARK: - FilterViewControllerDelegate

extension ViewController: FilterViewControllerDelegate {

    func filterViewController(
        _ controller: FilterViewController,
        didApplyRegion region: String?,
        sortByPopulation: Bool
    ) {
        self.selectedRegion = region
        self.sortByPopulation = sortByPopulation

        applyFilters()

        DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) { [weak self] in
            self?.view.makeToast("Filters applied")
        }
    }
}
