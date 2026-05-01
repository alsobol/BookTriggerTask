@isTest
private class BookTriggerTest {
    
    @isTest
    static void testInsertWithPositiveQuantity() {
        Book__c book = new Book__c(
            Title__c = 'Harry Potter and the Sorcerer\'s Stone',
            Price__c = 49.99,
            Quantity__c = 5
        );
        
        Test.startTest();
        insert book;
        Test.stopTest();
        
        Book__c inserted = [SELECT Available__c FROM Book__c WHERE Id = :book.Id LIMIT 1];
        System.assertEquals(true, inserted.Available__c, 
            'Available__c must be true when Quantity > 0');
    }
    
    @isTest
    static void testInsertWithZeroQuantity() {
        Book__c book = new Book__c(
            Title__c = 'Out of Stock Book',
            Price__c = 29.99,
            Quantity__c = 0
        );
        
        Test.startTest();
        insert book;
        Test.stopTest();
        
        Book__c inserted = [SELECT Available__c FROM Book__c WHERE Id = :book.Id LIMIT 1];
        System.assertEquals(false, inserted.Available__c, 
            'Available__c must be false when Quantity = 0');
    }
    
    @isTest
    static void testUpdateQuantityChangesAvailability() {
        Book__c book = new Book__c(
            Title__c = 'Restock Test',
            Price__c = 15.00,
            Quantity__c = 0
        );
        insert book;
        
        Test.startTest();
        book.Quantity__c = 12; 
        update book;
        Test.stopTest();
        
        Book__c updated = [SELECT Available__c FROM Book__c WHERE Id = :book.Id LIMIT 1];
        System.assertEquals(true, updated.Available__c, 
            'When updating Quantity > 0, the Available flag should become true.');
    }
}