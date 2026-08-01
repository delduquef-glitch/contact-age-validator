public with sharing class ContactTriggerHandler {

    public static void validateEmail(List<Contact> newContacts) {
        for (Contact c : newContacts) {
            if (String.isBlank(c.Email)) {
                c.addError('Contato precisa ter um e-mail preenchido.');
            }
        }
    }
}