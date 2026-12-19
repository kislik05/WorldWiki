# WorldWiki 🌍

**WorldWiki** is an iOS application for exploring information about countries around the world. It provides country data through a simple and user-friendly interface.

## Features

- **Countries List** — browse countries with flags, names, and regions.
- **Search** — find countries by name, capital, or region.
- **Country Details** — view detailed information, including capital, population, currencies, languages, and region.
- **Filter & Sort** — filter countries by region and sort them alphabetically or by population.
- **Loading State** — activity indicator while country data is being loaded.
- **Error Handling** — alert with a retry option when a network request fails.
- **Toast Notifications** — feedback when filters are applied.

## Screenshots

| Screen | Preview |
|---|---|
| Countries List | ![Countries List](Screenshots/countries-list.png) |
| Country Details | ![Country Details](Screenshots/country-details.png) |
| Filter & Sort | ![Filter & Sort](Screenshots/filter-sort.png) |
| Loading State | ![Loading State](Screenshots/loading.png) |
| Error State | ![Error State](Screenshots/error.png) |

## Technologies

- **Swift**
- **UIKit**
- **Storyboard**
- **Auto Layout**
- **UITableView** with a custom table view cell
- **UINavigationController**
- **URLSession** for networking
- **Codable** for JSON decoding
- **Delegation** for communication between view controllers
- **Swift Package Manager (SPM)**

### External Package

- [Toast-Swift 5.1.1](https://github.com/scalessec/Toast-Swift) — used to display toast notifications when filters are applied.

## API

WorldWiki uses the [countries.dev REST API](https://countries.dev/docs) to retrieve country information.

**Endpoint:**

```text
https://countries.dev/countries?fields=name,alpha2Code,capital,population,region,flag,currencies,languages&sort=name
```

The API provides country information in JSON format. The application uses `URLSession` to fetch the data and `Codable` to decode the response into Swift models.

No API key is required.

## Project Structure

```text
WorldWiki/
├── WorldWiki/
│   ├── Models/
│   │   └── Country.swift
│   ├── Service/
│   │   └── CountryService.swift
│   ├── AppDelegate.swift
│   ├── SceneDelegate.swift
│   ├── Assets.xcassets/
│   ├── CountryTableViewCell.swift
│   ├── DetailViewController.swift
│   ├── FilterViewController.swift
│   ├── Info.plist
│   ├── LaunchScreen.storyboard
│   ├── Main.storyboard
│   └── ViewController.swift
├── WorldWikiTests/
├── WorldWikiUITests/
├── Frameworks/
├── Screenshots/
└── README.md
```

## Installation

1. Clone the repository:

   ```bash
   git clone https://github.com/kislik05/WorldWiki.git
   ```

2. Open `WorldWiki.xcodeproj` in Xcode.
3. Wait for Swift Package Manager to resolve dependencies.
4. Select an iOS Simulator or connect an iPhone.
5. Build and run the application using **Cmd + R**.

## Requirements

- macOS
- Xcode
- iOS Simulator or a compatible iPhone

## Author

**Timofey Kislov**
