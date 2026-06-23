@isTest
global class RewardsCalloutServiceMock implements HttpCalloutMock {
  private Integer statusCode;
  private String responseBody;

  // Class mock pour simuler les réponses HTTP
  global RewardsCalloutServiceMock(Integer statusCode, String responseBody) {
    this.statusCode = statusCode;
    this.responseBody = responseBody;
  }

  // Implement this interface method
  global HTTPResponse respond(HTTPRequest request) {
    HttpResponse response = new HttpResponse();
      
    if (this.statusCode == 500 ) {
    	throw new CalloutException('{"message": "Internal Server Error"}');
    }
    response.setHeader('Content-Type', 'application/json');
    response.setBody(responseBody);
    response.setStatusCode(statusCode);
    return response;
  }
}
