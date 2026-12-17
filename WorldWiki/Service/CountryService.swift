import Foundation

class CountryService {

    private let urlString =
        "https://countries.dev/countries?fields=name,alpha2Code,capital,population,region,flag,currencies,languages&sort=name"

    func fetchCountries(
        completion: @escaping (Result<[Country], Error>) -> Void
    ) {

        guard let url = URL(string: urlString) else {
            return
        }

        let task = URLSession.shared.dataTask(with: url) { data, response, error in

            if let error = error {
                completion(.failure(error))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse,
                  let data = data else {
                return
            }

            guard httpResponse.statusCode == 200 else {
                let message = String(data: data, encoding: .utf8) ?? "Unknown error"

                let error = NSError(
                    domain: "CountryService",
                    code: httpResponse.statusCode,
                    userInfo: [NSLocalizedDescriptionKey: message]
                )

                completion(.failure(error))
                return
            }

            do {
                let countries = try JSONDecoder().decode(
                    [Country].self,
                    from: data
                )

                completion(.success(countries))

            } catch {
                completion(.failure(error))
            }
        }

        task.resume()
    }
}
