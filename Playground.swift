import Playgrounds

#Playground {
    enum NetworkError: Error{
        case badURL
        case noData
        case serverError(code: Int)
    }
    enum LoadedState{
        case idle, loading, loaded([String]), failed(Error)
    }
    
    let a = LoadedState.loaded(["Msg1", "Msg2", "Msg3"])
    let b = LoadedState.failed(NetworkError.serverError(code: 502))
    
    func fetchapi(from api: LoadedState) throws{
        switch api {
        case .idle:
            print("Not fetching")
        case .loading:
            print("Fetching")
        case .loaded(let array):
            print("Fetched")
        case .failed(let error):
            throw error
        }
    }
    do{
        try fetchapi(from: a)
        try fetchapi(from: b)
    }
    catch NetworkError.badURL{
        print("Unable to fetch api due to \(NetworkError.badURL)")
    }
    catch NetworkError.serverError(let code){
        print("Server returned: \(code)")
    }
    catch{
        print(error)
    }
    
    let result = try? fetchapi(from: b)
}
