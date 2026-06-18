global with sharing class PG_NEXA_Case_Intake_API {
    global class CaseRequest {
        public String PG_AccessToken__c;
        public String PG_Field1__c;
        public String PG_Field2__c;
        // Add all required PG fields here, only supplied fields to be populated
    }
    global class CaseResponse {
        public String id;
        public String caseNumber;
        public String accessToken;
        public String error;
    }
    @RestResource(urlMapping='/services/apexrest/pg/v1/cases')
    global with sharing class Resource {
        @HttpPost
        global static CaseResponse doPost() {
            RestRequest req = RestContext.request;
            RestResponse res = RestContext.response;
            CaseRequest requestBody;
            try {
                requestBody = (CaseRequest)JSON.deserialize(req.requestBody.toString(), CaseRequest.class);
            } catch (Exception ex) {
                res.statusCode = 400;
                CaseResponse errorRes = new CaseResponse();
                errorRes.error = 'Invalid JSON request body.';
                return errorRes;
            }
            if (String.isNotBlank(requestBody.PG_AccessToken__c)) {
                List<Case> dupCases = [SELECT Id FROM Case WHERE PG_AccessToken__c = :requestBody.PG_AccessToken__c LIMIT 1];
                if (!dupCases.isEmpty()) {
                    res.statusCode = 409;
                    CaseResponse conflictRes = new CaseResponse();
                    conflictRes.error = 'Case duplicate: Access token already exists.';
                    return conflictRes;
                }
            }
            List<String> missingFields = new List<String>();
            if (String.isBlank(requestBody.PG_Field1__c)) missingFields.add('PG_Field1__c');
            if (String.isBlank(requestBody.PG_Field2__c)) missingFields.add('PG_Field2__c');
            // Validate required fields explicitly supplied
            if (!missingFields.isEmpty()) {
                res.statusCode = 400;
                CaseResponse errRes = new CaseResponse();
                errRes.error = 'Missing required fields: ' + String.join(missingFields, ', ');
                return errRes;
            }
            Case c = new Case();
            if (!String.isBlank(requestBody.PG_Field1__c)) c.PG_Field1__c = requestBody.PG_Field1__c;
            if (!String.isBlank(requestBody.PG_Field2__c)) c.PG_Field2__c = requestBody.PG_Field2__c;
            // Only populate fields present in payload, do not overwrite system fields
            c.PG_AccessToken__c = Crypto.generateDigest('SHA1', Blob.valueOf(UserInfo.getUserId() + String.valueOf(Datetime.now().getTime()) + JSON.serialize(requestBody))).toHex();
            try {
                insert c;
            } catch (DmlException de) {
                res.statusCode = 400;
                CaseResponse errRes = new CaseResponse();
                errRes.error = 'Field validation failed: ' + de.getMessage();
                return errRes;
            }
            CaseResult__c insertedCase = [SELECT Id, CaseNumber, PG_AccessToken__c FROM Case WHERE Id = :c.Id LIMIT 1];
            CaseResponse successRes = new CaseResponse();
            successRes.id = insertedCase.Id;
            successRes.caseNumber = insertedCase.CaseNumber;
            successRes.accessToken = insertedCase.PG_AccessToken__c;
            res.statusCode = 201;
            return successRes;
        }
    }
}
