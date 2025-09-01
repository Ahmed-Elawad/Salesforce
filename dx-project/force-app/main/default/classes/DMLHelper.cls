public with sharing class DMLHelper {
    
    public DMLHelper(){
        this.sObjectMap = new Map<String, Records>();
    }

    public DMLHelper(List<Sobject> records) {
        this.sObjectMap = new Map<String, Records>();
        for (Sobject record : records) {
            String type = record?.getSObjectType();
            
            if (type == null) {
                continue;
            }
            
            Records recordsForType = this.sObjectMap.get(type);
            if (recordsForType == null) {
                recordsForType = new Records(type);
                sObjectMap.put(recordsForType);
            }

            recordsForType.add(record);
        }
    }

    public Records runAllDml(){}

    public Records runInsertDml(){}

    public Records runDeleteDml(){}

    public Records runUpsertDml(){}

    public Map<String, Schema.SObjectType> globalDescribe {
        get {
            if (globalDescribe == null) {
                globalDescribe = SChema.getGlobalDescribe();
            }
            return globalDescribe;
        }
    }

    Map<String, Records> sObjectMap;

    void deleteRecords() {}

    void upsertRecords() {}

    void insertRecords() {}

    class Records {
        List<Database.DeleteResult> deleteResultPerRecord;
        List<Database.SaveResult> saveResultPerRecord;
        List<Database.SaveResult> updateResultPerRecord;
        List<Database.UpsertResult> upsertResultPerRecord;
        List<SObject> records;
        String sObjectType;

        public Records(String sObjectType) {
            this.sObjectType = sObjectType;
            this.records = new List<SObject>();
        }

        // needs to handle duplicated ids: pass in account with id 1 multiple times
        public add(SObject record){
            this.records.add(record);
        }

        public remove(String property, String value){
            List<SObject> newList = new List<SObject>();
            for (SObject rec : this.records) {
                if (!rec.get(prop) == value) {
                    newList.add(rec);
                }
            }
            this.records = newList;
        }
    }
}