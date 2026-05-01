public class BookTriggerHelper {

   public static void setAvailability(List<Book__c> books){
        for(Book__c book : books){
            if(book.Quantity__c != null && book.Quantity__c > 0){
                book.Available__c = true;
            }else{
                book.Available__c = false;
            }
        }
    }
}