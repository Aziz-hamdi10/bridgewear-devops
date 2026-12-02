// =============================================
// 1. Importation des modules
// =============================================

const Subscription = require('../../../models/Subscription');
const router = require('../../../routes/Subscription');


// =============================================
// 2. Récupération du handler de la route Express
// =============================================

const handler = router.stack.find(
    l => l.route?.path === '/check-following'
).route.stack[0].handle;


// =============================================
// 3. Préparation des données de test
// =============================================

let res;

const req = {
    body: {
        currentUser: 'user-a',
        targetUser: 'user-b'
    }
};


// =============================================
// 4. Préparation avant chaque test
// =============================================

beforeEach(() => {
    res = {
        status: jest.fn().mockReturnThis(),
        json: jest.fn()
    };
});


// =============================================
// TEST 01 et TEST 02 : Vérification de l'abonnement
// =============================================

test.each([
    [{}, true],
    [null, false]
])('returns following status for %p', async (record, expected) => {

    // Arrange : simuler la recherche MongoDB
    const find = jest.spyOn(Subscription, 'findOne')
        .mockResolvedValue(record);

    // Act : exécuter la route Express
    await handler(req, res);

    // Assert : vérifier les paramètres de recherche
    expect(find).toHaveBeenCalledWith({
        subscriber: 'user-a',
        subscribedTo: 'user-b'
    });

    // Assert : vérifier le statut d'abonnement retourné
    expect(res.json).toHaveBeenCalledWith({
        isFollowing: expected
    });

});


// =============================================
// TEST 03 : Gestion d'une erreur MongoDB
// =============================================

test('handles subscription lookup failure', async () => {

    // Arrange : masquer les erreurs volontaires
    jest.spyOn(console, 'error')
        .mockImplementation(() => {});

    // Simuler une erreur lors de la recherche MongoDB
    jest.spyOn(Subscription, 'findOne')
        .mockRejectedValue(new Error('test failure'));

    // Act : exécuter la route Express
    await handler(req, res);

    // Assert : vérifier le statut HTTP 500
    expect(res.status).toHaveBeenCalledWith(500);

    // Assert : vérifier le message d'erreur
    expect(res.json).toHaveBeenCalledWith({
        error: 'Internal Server Error'
    });

});