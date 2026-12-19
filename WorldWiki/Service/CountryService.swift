
import Foundation


class CountryService {

    private let urlString =
        "https://countries.dev/countries?fields=name,alpha2Code,capital,population,region,flag,currencies,languages&sort=name"

    func fetchCountries(
        completion: @escaping (Result<[Country], Error>) -> Void
    ) {

        guard let url = URL(string: urlString) else {
            let error = NSError(
                domain: "CountryService",
                code: 0,
                userInfo: [
                    NSLocalizedDescriptionKey: "Invalid API URL"
                ]
            )
            completion(.failure(error))
            return
        }

        var request = URLRequest(
            url: url,
            cachePolicy: .reloadIgnoringLocalCacheData,
            timeoutInterval: 15
        )

        request.httpMethod = "GET"

        let task = URLSession.shared.dataTask(with: request) {
            data, response, error in

            if let error = error {
                completion(.failure(error))
                return
            }

            guard let httpResponse = response as? HTTPURLResponse,
                  let data = data else {
                let error = NSError(
                    domain: "CountryService",
                    code: 0,
                    userInfo: [
                        NSLocalizedDescriptionKey: "Invalid server response"
                    ]
                )
                completion(.failure(error))
                return
            }

            guard httpResponse.statusCode == 200 else {
                let error = NSError(
                    domain: "CountryService",
                    code: httpResponse.statusCode,
                    userInfo: [
                        NSLocalizedDescriptionKey:
                            "Server error: \(httpResponse.statusCode)"
                    ]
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
