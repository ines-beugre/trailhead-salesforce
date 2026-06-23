@isTest
private class WellnessJourneyRewardsBatchTest {

  @testSetup
  static void setup(){

    List<Wellness_Journey__c> journeys = new List<Wellness_Journey__c>();
    User user = [SELECT Id, Name, Username FROM User WHERE Id = :UserInfo.getUserId() LIMIT 1];
     
    for (Integer i = 1; i<=12; i++) {
      Wellness_Journey__c journey = new Wellness_Journey__c(
        Name = 'Journey ' + i,
        Status__c = 'Complete',
        Completion_Date__c = Date.today().addDays(-90),
        OwnerId = user.Id
      );
      journeys.add(journey);
    }
    System.debug('journeys: ' + journeys.size());
    insert journeys;
      
  }

  @isTest
  static void testDate() {
    Date startDate = Date.today();
    Date endDate = startDate.addMonths(3).addDays(-1);
    System.debug('startDate: ' + startDate);
    System.debug('startDate: ' + endDate);
  }
    
  @isTest
  static void testBatchExecution() { 
    // Mocking the HTTP response for RewardsCalloutService
	  Test.setMock(HttpCalloutMock.class, new RewardsCalloutServiceMock(200, '{"message": "Success"}'));

    Test.startTest();
    WellnessJourneyRewardsBatch batch = new WellnessJourneyRewardsBatch();
    Id batchId = Database.executeBatch(batch);
    Test.stopTest();
    System.assertEquals(12, [SELECT COUNT() FROM Wellness_Journey__c WHERE Status__c = 'Complete']); 
  }
}