public with sharing class Factilitator {
    public static void callGetGlobalDescribe() {
        System.debug(Performance.getGlobalDescribe());
    }

    public static void callGetGlobalDescribeNTimes(Integer n) {
        while(n > 0) {
            Performance.singleSchemaGlobalDescribeCall();
            n--;
        }
    }


}
