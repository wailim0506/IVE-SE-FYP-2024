//
//  databaseController.swift
//  fyp2024
//
//  Created by HwH on 2/5/25.
//

import MySQLKit
import NIOCore

final class databaseController {
    private let connectionPool: EventLoopGroupConnectionPool<MySQLConnectionSource>
    private let eventLoopGroup: EventLoopGroup
    private let hostname: String = "db"
    private let port: Int = 3306
    private let username: String = "root"
    private let password: String = "fyp2024"
    private let database: String = "fyp2024"
    
    //Initializer
    init()
    {
        // Create the event loop group
        self.eventLoopGroup = MultiThreadedEventLoopGroup(numberOfThreads: 1)

        // Create the MySQL configuration
        let configuration = MySQLConfiguration(
            hostname: hostname,
            port: port,
            username: username,
            password: password,
            database: database
        )

        // Initialize the connection pool
        self.connectionPool = EventLoopGroupConnectionPool(
            source: MySQLConnectionSource(configuration: configuration),
            on: eventLoopGroup
        )
    }

    //Process the sql string
    func processData(sqlStr: String) -> EventLoopFuture<[MySQLRow]> {
        return connectionPool.withConnection { connection in
            return connection.query(sqlStr)
        }
    }

    //Shutdown
    func shutdown() {
        connectionPool.shutdown()
        try! eventLoopGroup.syncShutdownGracefully()
    }
}
