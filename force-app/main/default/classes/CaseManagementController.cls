public without sharing class CaseManagementController {
    @InvocableMethod(label='case status' description='Return case status, when user ask for it, for example user can say what is status of case no 1000 ')
    public Static list<String> CaseManagementController(List<String> caseNumber) {
        List<Case> cases=[Select id,status from Case where Casenumber =:caseNumber[0] LIMIT 1];

        if(cases.size()>0){
            return new List<String> {cases[0].status};
        }
        else{
            return  new List<String> {'Case  number is not valid'};
        }
    }
}