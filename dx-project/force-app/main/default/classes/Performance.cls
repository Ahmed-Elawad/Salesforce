public with sharing class Performance {
    public static void singleSchemaGlobalDescribeCall() {
        Map<String, Schema.SObjectType> gd = Schema.getGlobalDescribe();
    }
    
    public static Map<String, Schema.SObjectType> getGlobalDescribe() {
        return Schema.getGlobalDescribe();
    }
}