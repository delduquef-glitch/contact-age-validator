try {
    insert new Contact(LastName = 'Teste Sem Email');
    System.debug('ERRO: deveria ter falhado, mas inseriu!');
} catch (Exception e) {
    System.debug('Bloqueado como esperado: ' + e.getMessage());
}