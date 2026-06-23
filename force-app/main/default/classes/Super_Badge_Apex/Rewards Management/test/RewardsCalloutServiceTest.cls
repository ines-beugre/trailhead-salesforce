@isTest
private class RewardsCalloutServiceTest {

  @isTest
  static void testSubmitUsersForRewardCalloutSuccess() {
    // Simuler une réponse 200 OK
    Test.setMock(HttpCalloutMock.class, new RewardsCalloutServiceMock(200, '{"message": "Success"}'));
    String jsonBody = '{"userId": "005XXXXXXXXXXXX", "fullName": "John Doe", "email": "john.doe@example.com", "username": "john.doe@example.com"}';
    Integer result = RewardsCalloutService.submitUsersForRewardCallout(jsonBody);
    System.assertEquals(200, result, 'Le code de statut doit être 200');
  }

  @isTest
  testSubmitUsersForRewardCalloutBadRequest() {
    Test.setMock(HttpCalloutMock.class, new RewardsCalloutServiceMock(400, '{"message": "Bad Request"}'));
    String jsonBody = '{"userId": "005XXXXXXXXXXXX", "fullName": "John Doe", "email": "john.doe@example.com", "username": "john.doe@example.com"}';
    Integer result = RewardsCalloutService.submitUsersForRewardCallout(jsonBody);
    System.assertEquals(400, result, 'Le code de statut doit être 400');
  }

  @isTest
  testSubmitUsersForRewardCalloutFailure() {
    Test.setMock(HttpCalloutMock.class, new RewardsCalloutServiceMock(500, '{"message": "Internal Server Error"}'));
    String jsonBody = '{"userId": "005XXXXXXXXXXXX", "fullName": "John Doe", "email": "john.doe@example.com", "username": "john.doe@example.com"}';
    Integer result = RewardsCalloutService.submitUsersForRewardCallout(jsonBody);
    System.assertEquals(500, result, 'Le code de statut doit être 500');
  }

}
