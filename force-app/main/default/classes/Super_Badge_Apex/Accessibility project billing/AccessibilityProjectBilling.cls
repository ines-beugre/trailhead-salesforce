global class AccessibilityProjectBilling{
  @Future(callout=true)
  public static void callBillingService(String projectId, Decimal billingAmount){
    BillingServiceProxy.InvoicesPortSoap11 stub = new BillingServiceProxy.InvoicesPortSoap11();
    System.debug('Start ... callBillingService');      

    try{
      //Setup username, password, billAmount, and projectid in BillingServiceProxy.project and then call billProject method
      BillingServiceProxy.project proxy = new BillingServiceProxy.project();
      proxy.username = '{!$Credential.BillingServiceCredential.username}';
      proxy.password = '{!$Credential.BillingServiceCredential.password}';
      proxy.projectId = projectId;
      proxy.billAmount = billingAmount;
      System.debug('proxy____: ' + proxy);        
      //If response is ok set Accessibility Project Status = Complete
      String response = stub.billProject(proxy);
      System.debug('response____: ' + response);      
      if (response == 'ok') {
        Accessibility_Project__c accessibilityProject = [SELECT Id, Status__c FROM Accessibility_Project__c WHERE Id = :projectId LIMIT 1];
        accessibilityProject.Status__c = 'Complete';
        System.debug('accessibilityProject____: ' + accessibilityProject);      
        update accessibilityProject;
      } else {
        System.debug('projectId____: ' + projectId);        
        System.debug('Billing service call failed for projectId: ' + projectId);
      }
    }
    catch(Exception e){
      System.debug('Error in callBillingService: ' + e.getMessage());
    }
        
  }
}