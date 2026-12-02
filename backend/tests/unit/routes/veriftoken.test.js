// =============================================
// 1. Importation des modules
// =============================================

const Frais = require('../../../models/frais');
const router = require('../../../routes/frais');


// =============================================
// 2. Récupération du handler de la route Express
// =============================================

function handler(path, method) {
    return router.stack.find(
        l => l.route?.path === path
            && l.route.methods[method]
    ).route.stack[0].handle;
}


// =============================================
// 3. Préparation avant chaque test
// =============================================

let res;

beforeEach(() => {
    res = {
        status: jest.fn().mockReturnThis(),
        json: jest.fn()
    };
});


// =============================================
// TEST 01 : Création des frais
// =============================================

test('creates fees', async () => {

    // Arrange : simuler l'enregistrement dans MongoDB
    jest.spyOn(Frais.prototype, 'save')
        .mockResolvedValue();

    // Act : exécuter la route avec les données de test
    await handler('/addfrais', 'post')(
        {
            body: {
                value: 12
            }
        },
        res
    );

    // Assert : vérifier le statut HTTP
    expect(res.status).toHaveBeenCalledWith(201);

    // Assert : vérifier la valeur retournée
    expect(res.json.mock.calls[0][0].frais.value)
        .toBe(12);

});


// =============================================
// TEST 02 : Récupération des derniers frais
// =============================================

test('returns latest fees', async () => {

    // Arrange : préparer les données fictives
    const value = {
        value: 12
    };

    // Simuler la méthode sort() et exec()
    const sort = jest.fn().mockReturnValue({
        exec: jest.fn().mockResolvedValue(value)
    });

    // Simuler la recherche MongoDB
    jest.spyOn(Frais, 'findOne')
        .mockReturnValue({ sort });

    // Act : exécuter la route GET
    await handler('/getLatestFrais', 'get')(
        {},
        res
    );

    // Assert : vérifier le tri décroissant par date
    expect(sort).toHaveBeenCalledWith({
        dateadd: -1
    });

    // Assert : vérifier le statut HTTP
    expect(res.status).toHaveBeenCalledWith(200);

    // Assert : vérifier la réponse JSON
    expect(res.json).toHaveBeenCalledWith({
        latestFrais: value
    });

});


// =============================================
// TEST 03 : Aucun frais disponible
// =============================================

test('returns 404 when no fees exist', async () => {

    // Arrange : simuler une recherche sans résultat
    jest.spyOn(Frais, 'findOne')
        .mockReturnValue({
            sort: () => ({
                exec: async () => null
            })
        });

    // Act : exécuter la route GET
    await handler('/getLatestFrais', 'get')(
        {},
        res
    );

    // Assert : vérifier le statut HTTP 404
    expect(res.status).toHaveBeenCalledWith(404);

});


// =============================================
// TEST 04 : Gestion d'une erreur MongoDB
// =============================================

test('handles database error', async () => {

    // Arrange : masquer les erreurs volontaires
    jest.spyOn(console, 'error')
        .mockImplementation(() => {});

    // Simuler une défaillance MongoDB
    jest.spyOn(Frais, 'findOne')
        .mockReturnValue({
            sort: () => ({
                exec: async () => {
                    throw Error('test failure');
                }
            })
        });

    // Act : exécuter la route GET
    await handler('/getLatestFrais', 'get')(
        {},
        res
    );

    // Assert : vérifier la gestion de l'erreur
    expect(res.status).toHaveBeenCalledWith(500);

});