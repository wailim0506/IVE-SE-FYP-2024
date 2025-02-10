import Foundation

class ApiConfig {
    static let shared = ApiConfig()
    private init() {}

    //in here change the ip address to your local server's ip address
    // check your wifi status , see the ip address (not the router address)
    let baseURL = "172.20.10.4" // Replace with your local server's IP address
}
