package soup4cj

/*
 * Validation exceptions, as thrown by the methods in Validate.
 */
public class ValidationException <: Exception {
    init(message: String) {
        super(message)
    }
}
