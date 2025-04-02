//
//  controllerLogin.swift
//  fyp2024
//
//  Created by Delta Lamda on 9/2/2025.
//

import Foundation

struct User {
    let id: Int
    let username: String
    // Add other user properties as needed

    init(json: [String: Any]) {
        self.id = json["id"] as? Int ?? 0
        self.username = json["username"] as? String ?? ""
        // Initialize other properties
    }
}

struct controllerLogin {
    static func login(username: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        guard let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/api/login.php") else { return }

        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        let body = "username=\(username)&password=\(password)"
        request.httpBody = body.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")

        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }

            guard let data = data else { return }
            do {
                let jsonResponse = try JSONSerialization.jsonObject(with: data, options: [])
                guard let jsonDict = jsonResponse as? [String: Any] else {
                    completion(.failure(NSError(domain: "", code: 0, userInfo: [NSLocalizedDescriptionKey: "Invalid response format"])))
                    return
                }
                
                if let status = jsonDict["status"] as? String, status == "success" {
                    let user = User(json: jsonDict["user"] as! [String: Any])
                    completion(.success(user))
                } else {
                    let errorMessage = (jsonDict["message"] as? String) ?? "Unknown error"
                    completion(.failure(NSError(domain: "", code: 0, userInfo: [NSLocalizedDescriptionKey: errorMessage])))
                }
            } catch {
                completion(.failure(error))
            }
        }
        task.resume()
    }
    
    static func register(username: String, email: String, password: String, completion: @escaping (Result<User, Error>) -> Void) {
        guard let url = URL(string: "http://\(ApiConfig.shared.baseURL):8000/api/register.php") else { return }
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        
        let body = "username=\(username)&email=\(email)&password=\(password)"
        request.httpBody = body.data(using: .utf8)
        request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
        
        let task = URLSession.shared.dataTask(with: request) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            
            guard let data = data else { return }
            do {
                let jsonResponse = try JSONSerialization.jsonObject(with: data, options: [])
                guard let jsonDict = jsonResponse as? [String: Any] else {
                    completion(.failure(NSError(domain: "", code: 0, userInfo: [NSLocalizedDescriptionKey: "Invalid response format"])))
                    return
                }
                
                if let status = jsonDict["status"] as? String, status == "success" {
                    let user = User(json: jsonDict["user"] as! [String: Any])
                    completion(.success(user))
                } else {
                    let errorMessage = (jsonDict["message"] as? String) ?? "Unknown error"
                    completion(.failure(NSError(domain: "", code: 0, userInfo: [NSLocalizedDescriptionKey: errorMessage])))
                }
            } catch {
                completion(.failure(error))
            }
        }
        task.resume()
    }
}
