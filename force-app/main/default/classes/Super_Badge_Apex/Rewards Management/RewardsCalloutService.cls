public with sharing class RewardsCalloutService {
  public static Integer submitUsersForRewardCallout(String jsonBody) {
    Http http = new Http();
    HttpRequest httpRequest = new HttpRequest();
    httpRequest.setMethod('POST');
    httpRequest.setEndpoint('https://balanced-fit-well-proxy-33i1n3.5sc6y6-4.usa-e2.cloudhub.io/api/' + '/rewards');
    httpRequest.setHeader('Content-Type', 'application/json');
    httpRequest.setBody(jsonBody);

    Integer statusCode;
    HttpResponse response;
    try {
      response = http.send(httpRequest);
      statusCode = response.getStatusCode();
      System.debug('response___: ' + response);
      System.debug('reponse-body: ' + statusCode);

    } catch (Exception error) {
      System.debug('Error: ' + error);
      //       System.error('Error: ' + error);

      statusCode = 500;
    }
    System.debug('response: '+response);

    return statusCode;
  }
}