@isTest
private class BillingCalloutServiceTest {

  @isTest 
  static void testBillingCallout() {
    // Test setup data
    Accessibility_Project__c testProject = new Accessibility_Project__c(Status__c = 'Complete', Amount__c = 100, Type__c = 'Sign Language Interpreters');
    insert testProject;

    Test.startTest();
    // Register the mock for HTTP callouts
    Test.setMock(WebServiceMock.class, new BillingCalloutServiceMock());

    // Execute code that performs the callout here, for example:
    AccessibilityProjectBilling.callBillingService(testProject.Id, 100);
    Test.stopTest();

    //Verify that the Accessibility_Project__c record was updated to 'Complete'
    testProject = [SELECT Id, Status__c FROM Accessibility_Project__c WHERE Id = :testProject.Id];
    System.assertEquals('Complete', testProject.Status__c, 'Project status should be Complete.');
  }
}