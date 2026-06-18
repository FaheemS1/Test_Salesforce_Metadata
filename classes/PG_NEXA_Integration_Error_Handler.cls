global with sharing class PG_NEXA_Integration_Error_Handler {
    global class ErrorResponse {
        public Integer statusCode;
        public String errorCode;
        public String message;
        public List<String> fields;
        public String retryAction;
        public String duplicateKey;
    }
    global static ErrorResponse handleValidationError(List<String> fields, String message) {
        ErrorResponse res = new ErrorResponse();
        res.statusCode = 400;
        res.errorCode = 'ValidationError';
        res.message = message;
        res.fields = fields;
        // Log error, do not log PII, accessToken, tokens, or confidential data
        return res;
    }
    global static ErrorResponse handleAuthError(String message) {
        ErrorResponse res = new ErrorResponse();
        res.statusCode = 401;
        res.errorCode = 'AuthError';
        res.message = message;
        res.retryAction = 'Re-authenticate';
        // Log error context, do not log tokens, credentials, or PII
        return res;
    }
    global static ErrorResponse handleDuplicate(String duplicateKey) {
        ErrorResponse res = new ErrorResponse();
        res.statusCode = 409;
        res.errorCode = 'Duplicate';
        res.duplicateKey = duplicateKey;
        res.message = 'Duplicate submission';
        // Log error context for duplicateKey
        return res;
    }
    // Additional logging utility methods for integration error object or event can be added as needed
}
