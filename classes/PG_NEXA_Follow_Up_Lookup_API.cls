global with sharing class PG_NEXA_Follow_Up_Lookup_API {
    global class ResponseBody {
        public String id;
        public String status;
        public String outcome;
        public Integer statusCode;
        public String errorCode;
        public String message;
    }
    @RestResource(urlMapping='/services/apexrest/pg/v1/cases/follow-up')
    @HttpGet
    global static ResponseBody doGet() {
        RestResponse res = RestContext.response;
        ResponseBody response = new ResponseBody();
        try {
            String token = RestContext.request.params.get('token');
            if(String.isBlank(token)) {
                res.statusCode = 401;
                response.errorCode = 'TokenMissing';
                response.message = 'Token is required.';
                return response;
            }
            List<Case> cases = [SELECT Id, Status, PG_Outcome__c, CreatedDate, PG_AccessToken__c FROM Case WHERE PG_AccessToken__c = :token];
            if(cases.isEmpty() || cases[0].PG_AccessToken__c == null || cases[0].CreatedDate == null || cases[0].CreatedDate < System.now().addDays(-90)) {
                res.statusCode = 401;
                response.errorCode = 'InvalidOrExpiredToken';
                response.message = 'Token invalid, expired, or not found.';
                return response;
            }
            Case c = cases[0];
            response.id = c.Id;
            response.status = String.valueOf(c.Status);
            response.outcome = String.valueOf(c.PG_Outcome__c);
            res.statusCode = 200;
        } catch(Exception e) {
            res.statusCode = 401;
            response.errorCode = 'LookupError';
            response.message = 'Unauthorized or token error.';
        }
        return response;
    }
}
