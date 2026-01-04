import FirebaseAuth
import Observation

@Observable
class AuthRepository {
    // This is the source of truth.
    // Any view reading this property will auto-update when it changes.
    var user: FirebaseAuth.User?
    var isReady = false
    
    // We keep the handle private
    private var handle: AuthStateDidChangeListenerHandle?

    init() {
        handle = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            self?.user = user
            self?.isReady = true
        }
    }
    
    func signIn(email: String, password: String) async throws {
        try await Auth.auth().signIn(withEmail: email, password: password)
    }
    
    func signOut()  throws {
        try Auth.auth().signOut()
    }
}
