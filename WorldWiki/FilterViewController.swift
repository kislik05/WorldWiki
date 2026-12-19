import UIKit

// MARK: - Filter Delegate

protocol FilterViewControllerDelegate: AnyObject {
    func filterViewController(
        _ controller: FilterViewController,
        didApplyRegion region: String?,
        sortByPopulation: Bool
    )
}

// MARK: - Filter View Controller

class FilterViewController: UIViewController {

    // MARK: - Outlets

    @IBOutlet private weak var regionPicker: UIPickerView!
    @IBOutlet private weak var sortControl: UISegmentedControl!

    // MARK: - Properties

    weak var delegate: FilterViewControllerDelegate?

    var regions: [String] = []
    var selectedRegion: String?
    var sortByPopulation = false

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()

        title = "Filter & Sort"

        regionPicker.dataSource = self
        regionPicker.delegate = self

        if let selectedRegion = selectedRegion,
           let index = regions.firstIndex(of: selectedRegion) {
            regionPicker.selectRow(index + 1, inComponent: 0, animated: false)
        }

        sortControl.selectedSegmentIndex = sortByPopulation ? 1 : 0
    }

    // MARK: - Actions

    @IBAction private func applyButtonTapped(_ sender: UIButton) {
        let selectedRow = regionPicker.selectedRow(inComponent: 0)

        let region: String? = selectedRow == 0
            ? nil
            : regions[selectedRow - 1]

        let sortByPopulation = sortControl.selectedSegmentIndex == 1

        delegate?.filterViewController(
            self,
            didApplyRegion: region,
            sortByPopulation: sortByPopulation
        )

        dismiss(animated: true)
    }

    @IBAction private func cancelButtonTapped(_ sender: UIButton) {
        dismiss(animated: true)
    }
}

// MARK: - UIPickerViewDataSource

extension FilterViewController: UIPickerViewDataSource {

    func numberOfComponents(in pickerView: UIPickerView) -> Int {
        return 1
    }

    func pickerView(
        _ pickerView: UIPickerView,
        numberOfRowsInComponent component: Int
    ) -> Int {
        return regions.count + 1
    }
}

// MARK: - UIPickerViewDelegate

extension FilterViewController: UIPickerViewDelegate {

    func pickerView(
        _ pickerView: UIPickerView,
        titleForRow row: Int,
        forComponent component: Int
    ) -> String? {
        if row == 0 {
            return "All regions"
        }

        return regions[row - 1]
    }
}
