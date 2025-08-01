public with sharing class SystemInstallationFormPDFController {
    
    // Properties for the Visualforce page
    public SciSystemInstallationFormHelper.HeaderData headerData { get; set; }
    public System_Installation__c systemInstallationRecord { get; set; }
    public List<SciSystemInstallationFormHelper.SectionWrapper> formSections { get; set; }
    public String errorMessage { get; set; }
    
    // URL Parameters
    public String opportunityId { get; set; }
    public String systemInstallationId { get; set; }
    
    /**
     * Constructor - Called when the page loads
     */
    public SystemInstallationFormPDFController() {
        // Initialize properties
        headerData = new SciSystemInstallationFormHelper.HeaderData();
        formSections = new List<SciSystemInstallationFormHelper.SectionWrapper>();
        errorMessage = '';
        
        // Get URL parameters
        opportunityId = ApexPages.currentPage().getParameters().get('opportunityId');
        systemInstallationId = ApexPages.currentPage().getParameters().get('systemInstallationId');
        
        // Load the data
        loadSystemInstallationData();
    }
    
    /**
     * Loads the system installation form data by calling the original controller
     */
    private void loadSystemInstallationData() {
        try {
            // Validate required parameters
            if (String.isBlank(opportunityId)) {
                throw new SystemInstallationFormPDFException('Opportunity ID is required as a URL parameter.');
            }
            
            // Call the original controller to get the system installation information
            SciSystemInstallationFormHelper.SystemInstallationSettingResponse response = 
                SciSystemInstallationFormCtrl.getSystemInstallationInformation(opportunityId);
            
            if (response != null) {
                if (response.status == 'success' || String.isBlank(response.status)) {
                    // Extract data from the response
                    this.headerData = response.headerdata != null ? response.headerdata : new SciSystemInstallationFormHelper.HeaderData();
                    this.systemInstallationRecord = response.systemInstallationRecord;
                    this.formSections = response.data != null ? response.data : new List<SciSystemInstallationFormHelper.SectionWrapper>();
                    
                    // Set default header title if not provided
                    if (String.isBlank(this.headerData.title)) {
                        this.headerData.title = 'System Installation Form';
                    }
                    
                } else {
                    // Handle error response
                    this.errorMessage = 'Error loading system installation data: ' + 
                        (String.isNotBlank(response.message) ? response.message : 'Unknown error occurred');
                    
                    // Set default values for error case
                    this.headerData.title = 'System Installation Form - Error';
                    this.formSections = new List<SciSystemInstallationFormHelper.SectionWrapper>();
                }
            } else {
                this.errorMessage = 'No response received from system installation controller';
                this.headerData.title = 'System Installation Form - No Data';
            }
            
        } catch (Exception e) {
            this.errorMessage = 'Exception occurred while loading data: ' + e.getMessage();
            this.headerData.title = 'System Installation Form - Exception';
            this.formSections = new List<SciSystemInstallationFormHelper.SectionWrapper>();
            
            // Log the error
            System.debug('SystemInstallationFormPDFController Error: ' + e.getMessage());
            System.debug('Stack Trace: ' + e.getStackTraceString());
        }
    }
    
    /**
     * Gets the formatted opportunity information for display
     */
    public String getOpportunityInfo() {
        if (String.isNotBlank(opportunityId)) {
            try {
                List<Opportunity> opps = [
                    SELECT Id, Name, Product_Interest__c, Type_of_Order__c, Account.Name 
                    FROM Opportunity 
                    WHERE Id = :opportunityId 
                    LIMIT 1
                ];
                
                if (!opps.isEmpty()) {
                    Opportunity opp = opps[0];
                    String info = 'Opportunity: ' + opp.Name;
                    
                    if (String.isNotBlank(opp.Account.Name)) {
                        info += ' | Account: ' + opp.Account.Name;
                    }
                    
                    if (String.isNotBlank(opp.Product_Interest__c)) {
                        info += ' | Product: ' + opp.Product_Interest__c;
                    }
                    
                    if (String.isNotBlank(opp.Type_of_Order__c)) {
                        info += ' | Order Type: ' + opp.Type_of_Order__c;
                    }
                    
                    return info;
                }
            } catch (Exception e) {
                System.debug('Error getting opportunity info: ' + e.getMessage());
            }
        }
        return 'Opportunity ID: ' + (String.isNotBlank(opportunityId) ? opportunityId : 'Not provided');
    }
    
    /**
     * Gets the current date/time for display
     */
    public String getCurrentDateTime() {
        return DateTime.now().format('MM/dd/yyyy HH:mm:ss');
    }
    
    /**
     * Checks if there are any form sections to display
     */
    public Boolean getHasFormSections() {
        return formSections != null && !formSections.isEmpty();
    }
    
    /**
     * Checks if there's an error to display
     */
    public Boolean getHasError() {
        return String.isNotBlank(errorMessage);
    }
    
    /**
     * Gets the form sections grouped by screen number for better organization
     */
    public Map<Integer, List<SciSystemInstallationFormHelper.SectionWrapper>> getFormSectionsByScreen() {
        Map<Integer, List<SciSystemInstallationFormHelper.SectionWrapper>> sectionsByScreen = 
            new Map<Integer, List<SciSystemInstallationFormHelper.SectionWrapper>>();
        
        if (formSections != null) {
            for (SciSystemInstallationFormHelper.SectionWrapper section : formSections) {
                Integer screenNo = section.screenNo != null ? section.screenNo : 1;
                
                if (!sectionsByScreen.containsKey(screenNo)) {
                    sectionsByScreen.put(screenNo, new List<SciSystemInstallationFormHelper.SectionWrapper>());
                }
                
                sectionsByScreen.get(screenNo).add(section);
            }
        }
        
        return sectionsByScreen;
    }
    
    /**
     * Custom exception class for PDF controller errors
     */
    public class SystemInstallationFormPDFException extends Exception {}
}