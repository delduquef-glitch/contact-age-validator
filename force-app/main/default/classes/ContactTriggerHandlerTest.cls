@isTest
private class ContactTriggerHandlerTest {

    @isTest
    static void testContactSemEmail() {
        Contact c = new Contact(LastName = 'Silva');

        Test.startTest();
        try {
            insert c;
            System.assert(false, 'Deveria ter lançado uma exceção');
        } catch (DmlException e) {
            System.assert(e.getMessage().contains('e-mail'));
        }
        Test.stopTest();
    }

    @isTest
    static void testContactComEmail() {
        Contact c = new Contact(LastName = 'Silva', Email = 'silva@teste.com');

        Test.startTest();
        insert c;
        Test.stopTest();

        System.assertNotEquals(null, c.Id);
    }
}