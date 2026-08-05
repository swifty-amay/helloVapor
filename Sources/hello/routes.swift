import Vapor

func routes(_ app: Application) throws {
    app.get { req async in
        "It works!"
    }

    app.get("hello") { req async -> String in
        "Hello, world!"
    }
    
    app.get("readChunks"){ req async throws -> String in
        
        let file = try await req.fileio.readFile(at: "/path/to/file")
        for try await chunk in file{
            print(chunk)
        }
        
        return ""
    }
    
    app.get("user"){req -> String in
        return "Amay"
    }
    
    app.get("hi"){req async throws -> View in
        let context = HelloContext()
        return try await req.view.render("child", context)
    }
}
