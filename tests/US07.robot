*** Settings ***
Documentation     US-07 : Faire une demande de réservation
Resource          ../resources/commun.resource
Resource          ../resources/connexion.resource
Resource          ../resources/logement.resource
Resource          ../resources/espace_voyageur.resource
Resource          ../resources/variables.resource
Resource          ../resources/espace_hote.resource
Test Setup        Ouvrir Homey
Test Teardown     Fermer Le Navigateur

*** Test Cases ***
US07-1 Envoyer Une Demande Sur Des Dates Libres Pour 3 Nuits, 2 Adultes Et Avec Un Message
    [Documentation]    Envoyer une demande sur des dates libres pour 3 nuits, 2 adultes et
    ...                avec un message : confirmation affichée, statut « À L'ÉTUDE » côté voyageur,
    ...                « NOUVEAU » côté hôte, message reçu, total correct et nuits « En attente ».
    ...                ANOMALIE : en mode desktop, le champ message (guest_message) est absent du
    ...                formulaire de la barre latérale (affiché uniquement en mode mobile).
    ...                NOTE (après correction) : retirer « Run Keyword And Continue On Failure »
    ...                sur « Saisir Un Message A L'hôte » et le tag « anomalie », puis vérifier
    ...                le ciblage desktop des localisateurs dans logement.resource.
    [Tags]    US07-1    MUST    anomalie
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_1}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_1}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes    ${NB_ADULTES}
    # ANOMALIE : champ message absent en desktop ; on continue pour vérifier les états suivants.
    # NOTE : une fois corrigée, rétablir l'appel direct : Saisir Un Message A L'hôte    ${MESSAGE_VOYAGEURS}
    Run Keyword And Continue On Failure    Saisir Un Message A L'hôte    ${MESSAGE_VOYAGEURS}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    Fermer Le Formulaire De Reservation
    Affichage De La Page D'Annonce
    Ouvrir Le Tableau De Bord
    Vérifier Le Statut « À L'ÉTUDE » Côté Voyageur    statut=À L'ÉTUDE
    Ouvrir Le Détail De La Réservation
    Vérifier Le Séjour De La Réservation    ${debut}    ${fin}    ${NB_NUITS}    ${NB_ADULTES}
    Vérifier Le Total De La Réservation Dénia    ${NB_NUITS}
    Réinitialiser Session Voyageurs
    Se Connecter En Tant Que Hote Dénia
    Vérifier Le Statut « NOUVEAU » Côté Hôte Dans Le Tableau De Bord    statut=NOUVEAU
    Vérifier Le Statut « NOUVEAU » Côté Hôte Dans Réservations   statut=NOUVEAU


US07-2 Envoyer Une Demande Avec Un Message De 1 Caractère
    [Documentation]    Envoyer une demande avec un message de 1 caractère : demande créée et message
    ...                intégralement transmis à l'hôte.
    ...                ANOMALIE : en mode desktop, le champ message (guest_message) est absent du
    ...                formulaire de la barre latérale (affiché uniquement en mode mobile).
    ...                NOTE (après correction) : retirer « Run Keyword And Continue On Failure »
    ...                sur « Saisir Un Message A L'hôte » et le tag « anomalie », puis vérifier
    ...                le ciblage desktop des localisateurs dans logement.resource.
    [Tags]    US07-2    MUST    anomalie
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_2}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_2}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes    ${NB_ADULTES}
    Run Keyword And Continue On Failure    Saisir Un Message A L'hôte    ${MESSAGE_1_CARACTERE}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    Fermer Le Formulaire De Reservation
    Affichage De La Page D'Annonce
    Réinitialiser Session Voyageurs
    Se Connecter En Tant Que Hote Dénia
    Vérifier Le Statut « NOUVEAU » Côté Hôte Dans Le Tableau De Bord    statut=NOUVEAU
    Vérifier Le Statut « NOUVEAU » Côté Hôte Dans Réservations   statut=NOUVEAU
    Consulter Le Message Côté Hôte
    Le Message Reçu Contient    ${MESSAGE_1_CARACTERE}


US07-3 Envoyer Une Demande Avec Un Message De 1000 Caractères
    [Documentation]    Envoyer une demande avec un message de 1000 caractères : demande créée et message
    ...                intégralement transmis à l'hôte.
    ...                ANOMALIE : en mode desktop, le champ message (guest_message) est absent du
    ...                formulaire de la barre latérale (affiché uniquement en mode mobile).
    ...                NOTE (après correction) : retirer « Run Keyword And Continue On Failure »
    ...                sur « Saisir Un Message A L'hôte » et le tag « anomalie », puis vérifier
    ...                le ciblage desktop des localisateurs dans logement.resource.
    [Tags]    US07-3    MUST    anomalie
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_3}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_3}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Run Keyword And Continue On Failure    Saisir Un Message A L'hôte    ${MESSAGE_1000_CARACTERE}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    Fermer Le Formulaire De Reservation
    Affichage De La Page D'Annonce
    Réinitialiser Session Voyageurs
    Se Connecter En Tant Que Hote Dénia
    Vérifier Le Statut « NOUVEAU » Côté Hôte Dans Le Tableau De Bord    statut=NOUVEAU
    Vérifier Le Statut « NOUVEAU » Côté Hôte Dans Réservations   statut=NOUVEAU
    Consulter Le Message Côté Hôte
    Le Message Reçu Contient    ${MESSAGE_1000_CARACTERE}



US07-4 Demander Une Période Englobant Des Nuits « En Attente »
    [Documentation]    Cas invalide : demander une période englobant des nuits « En attente »
    ...                (commence avant et finit après) : message « Vos dates ne sont pas disponibles »
    ...                affiché et aucune nouvelle demande créée côté hôte.
    [Tags]    US07-4    MUST
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    # Précondition : une demande met 3 nuits « En attente »
    ${debut_attente}=    Calculer Date    ${JOUR_ARRIVEE_US07_4_ATTENTE}
    ${fin_attente}=      Calculer Date    ${JOUR_DEPART_US07_4_ATTENTE}
    Renseigner Les Dates Du Séjour    ${debut_attente}    ${fin_attente}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes  ${NB_ADULTES}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    # Cas testé : période englobant les nuits en attente
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_4}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_4}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Indisponibles
    Le Bouton De Demande Est Désactivé
    # Vérification côté hôte : la demande en attente existe, aucune nouvelle demande
    Réinitialiser Session Voyageurs
    Se Connecter En Tant Que Hote Dénia
    Le Nombre De Demandes Pour Le Séjour Est    ${debut_attente}    ${fin_attente}    1
    Le Nombre De Demandes Pour Le Séjour Est    ${debut}            ${fin}            0


US07-5 Demander Une Période Chevauchant Uniquement La Première Nuit D'une Demande « En Attente »
    [Documentation]    Limite invalide : demander une période chevauchant uniquement la première nuit
    ...                d'une demande « En attente » : la période est refusée et aucune nouvelle demande
    ...                n'est créée côté hôte.
    ...                ÉCART AVEC L'ÉNONCÉ : la SPEC prévoit le message « Vos dates ne sont pas disponibles ».
    ...                Comportement réel : le jour de départ est désactivé dans le calendrier (curseur
    ...                « interdit »), la saisie est bloquée avant tout message. Le test vérifie ce comportement.
    [Tags]    US07-5    MUST
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    # Précondition : une demande met 3 nuits « En attente »
    ${debut_attente}=    Calculer Date    ${JOUR_ARRIVEE_US07_5_ATTENTE}
    ${fin_attente}=      Calculer Date    ${JOUR_DEPART_US07_5_ATTENTE}
    Renseigner Les Dates Du Séjour    ${debut_attente}    ${fin_attente}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    # Cas testé : période dont seule la dernière nuit = 1re nuit de la demande en attente
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_5}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_5}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    La Date De Départ N'est Pas Sélectionnable
    # Vérification côté hôte : la demande en attente existe, aucune nouvelle demande
    Réinitialiser Session Voyageurs
    Se Connecter En Tant Que Hote Dénia
    Le Nombre De Demandes Pour Le Séjour Est    ${debut_attente}    ${fin_attente}    1
    Le Nombre De Demandes Pour Le Séjour Est    ${debut}            ${fin}            0


US07-6 Demander Une Période Chevauchant Uniquement La Dernière Nuit D'une Demande « En Attente »
    [Documentation]    Limite invalide : demander une période chevauchant uniquement la dernière nuit
    ...                d'une demande « En attente » : la période est refusée et aucune nouvelle demande
    ...                n'est créée côté hôte.
    ...                ÉCART AVEC LES SFD : la SPEC prévoit le message « Vos dates ne sont pas disponibles ».
    ...                Comportement réel : le jour d'arrivée est désactivé dans le calendrier (curseur
    ...                « interdit »), la saisie est bloquée avant tout message. Le test vérifie ce comportement.
    [Tags]    US07-6    MUST
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    # Précondition : une demande met 3 nuits « En attente »
    ${debut_attente}=    Calculer Date    ${JOUR_ARRIVEE_US07_6_ATTENTE}
    ${fin_attente}=      Calculer Date    ${JOUR_DEPART_US07_6_ATTENTE}
    Renseigner Les Dates Du Séjour    ${debut_attente}    ${fin_attente}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    # Cas testé : période dont la 1re nuit = dernière nuit de la demande en attente
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_6}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_6}
    Sélectionner La Date D'arrivée    ${debut}
    La Date D'arrivée N'est Pas Sélectionnable
    # Vérification côté hôte : la demande en attente existe, aucune nouvelle demande
    Réinitialiser Session Voyageurs
    Se Connecter En Tant Que Hote Dénia
    Le Nombre De Demandes Pour Le Séjour Est    ${debut_attente}    ${fin_attente}    1
    Le Nombre De Demandes Pour Le Séjour Est    ${debut}            ${fin}            0


US07-7 Demander Une Période Entièrement Comprise Dans Une Demande « En Attente »
    [Documentation]    Cas invalide : demander une période entièrement comprise dans une demande
    ...                « En attente » : la période est refusée et aucune nouvelle demande n'est créée côté hôte.
    ...                ÉCART AVEC LES SFD : la SPEC prévoit le message « Vos dates ne sont pas disponibles ».
    ...                Comportement réel : le jour d'arrivée est désactivé dans le calendrier (curseur
    ...                « interdit »), la saisie est bloquée avant tout message. Le test vérifie ce comportement.
    [Tags]    US07-7    MUST
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    # Précondition : une demande met 3 nuits « En attente »
    ${debut_attente}=    Calculer Date    ${JOUR_ARRIVEE_US07_7_ATTENTE}
    ${fin_attente}=      Calculer Date    ${JOUR_DEPART_US07_7_ATTENTE}
    Renseigner Les Dates Du Séjour    ${debut_attente}    ${fin_attente}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    # Cas testé : période entièrement comprise dans la demande en attente
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_7}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_7}
    Sélectionner La Date D'arrivée    ${debut}
    La Date D'arrivée N'est Pas Sélectionnable
    # Vérification côté hôte : la demande en attente existe, aucune nouvelle demande
    Réinitialiser Session Voyageurs
    Se Connecter En Tant Que Hote Dénia
    Le Nombre De Demandes Pour Le Séjour Est    ${debut_attente}    ${fin_attente}    1
    Le Nombre De Demandes Pour Le Séjour Est    ${debut}            ${fin}            0

US07-8 Demander Exactement Les Mêmes Dates Qu'une Demande « En Attente »
    [Documentation]    Cas invalide : demander exactement les mêmes dates qu'une demande « En attente » :
    ...                message « Vos dates ne sont pas disponibles » affiché et aucune nouvelle demande
    ...                créée côté hôte.
    [Tags]    US07-8    MUST
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    # Précondition : une demande met 1 nuit « En attente »
    ${debut_attente}=    Calculer Date    ${JOUR_ARRIVEE_US07_8_ATTENTE}
    ${fin_attente}=      Calculer Date    ${JOUR_DEPART_US07_8_ATTENTE}
    Renseigner Les Dates Du Séjour    ${debut_attente}    ${fin_attente}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    # Cas testé : même période que la précondition
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_8}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_8}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Indisponibles
    Le Bouton De Demande Est Désactivé
    # Vérification côté hôte : mêmes dates, donc une seule demande (celle de la précondition).
    # Une nouvelle demande créée donnerait 2.
    Réinitialiser Session Voyageurs
    Se Connecter En Tant Que Hote Dénia
    Le Nombre De Demandes Pour Le Séjour Est    ${debut_attente}    ${fin_attente}    1


US07-9 Demander Une Période Ayant Une Date De Départ Egale Au Jour D'Arrivée D'une Demande « En Attente »
    [Documentation]    Limite valide : demander une période dont la date de départ est égale au jour
    ...                d'arrivée d'une demande « En attente » : la période est acceptée, message
    ...                « Vos dates sont disponibles! » affiché et bouton de demande activé.
    ...                La 2e demande n'est pas envoyée : le Teardown n'annule que la demande la plus récente.
    [Tags]    US07-9    MUST
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    # Précondition : une demande met 2 nuits « En attente »
    ${debut_attente}=    Calculer Date    ${JOUR_ARRIVEE_US07_9_ATTENTE}
    ${fin_attente}=      Calculer Date    ${JOUR_DEPART_US07_9_ATTENTE}
    Renseigner Les Dates Du Séjour    ${debut_attente}    ${fin_attente}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    # Cas testé : période dont la date de départ = jour d'arrivée de la demande en attente
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_9}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_9}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Le Bouton De Demande Est Activé


US07-10 Demander Une Période Ayant Une Date D'Arrivée Egale Au Jour De Départ D'une Demande « En Attente »
    [Documentation]    Limite valide : demander une période dont la date d'arrivée est égale au jour
    ...                de départ d'une demande « En attente » : la période est acceptée, message
    ...                « Vos dates sont disponibles! » affiché et bouton de demande activé.
    ...                La 2e demande n'est pas envoyée : le Teardown n'annule que la demande la plus récente.
    [Tags]    US07-10    MUST
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    # Précondition : une demande met 2 nuits « En attente »
    ${debut_attente}=    Calculer Date    ${JOUR_ARRIVEE_US07_10_ATTENTE}
    ${fin_attente}=      Calculer Date    ${JOUR_DEPART_US07_10_ATTENTE}
    Renseigner Les Dates Du Séjour    ${debut_attente}    ${fin_attente}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    # Cas testé : période dont la date d'arrivée = jour de départ de la demande en attente
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_10}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_10}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Le Bouton De Demande Est Activé

US07-11 Calculer Le Prix De 2 Nuits
    [Documentation]   Représentatif : calculer le prix de 2 nuits à 80 €, nettoyage 40 €, dépôt 200 € et impôts 20 % :
    ...               détail correct (80 € x 2 nuits = 160 €, nettoyage 40 €, dépôt 200 €, impôts 40 €) et total de 440,00 €.
    ...               Taux de 20 % confirmé par le PO (l'exemple de la US indique 10 %).
    [Tags]    US07-11    MUST
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Xabia
    # Dates cherchées dans le calendrier : évite les nuits prises par des demandes non annulables
    Ouvrir Le Calendrier De Réservation
    ${debut}    ${fin}=    Trouver Une Période Libre    2
    Cliquer Sur Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Vérifier Le Détail De La Réservation Avant De Soumettre La Réservation    ${US07_11_NUITS}    ${US07_11_NETTOYAGE}    ${US07_11_DEPOT}    ${US07_11_IMPOTS}    ${US07_11_TOTAL}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    Ouvrir Le Tableau De Bord
    Ouvrir Le Détail De La Réservation
    Vérifier Le Détail Après Le Paiement    ${US07_11_NUITS}    ${US07_11_NETTOYAGE}    ${US07_11_DEPOT}    ${US07_11_IMPOTS}    ${US07_11_TOTAL}


US07-12 Calculer Le Prix D'une seule Nuit
    [Documentation]   Limite valide : calculer le prix d'une seule nuit avec les mêmes tarifs que l'US07-11 :
    ...               détail correct (80 € x 1 nuit = 80 €, nettoyage 40 €, dépôt 200 €, impôts 24 €) et total de 344,00 €.
    [Tags]    US07-12    MUST
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Xabia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_12}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_12}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Vérifier Le Détail De La Réservation Avant De Soumettre La Réservation    ${US07_12_NUITS}    ${US07_12_NETTOYAGE}    ${US07_12_DEPOT}    ${US07_12_IMPOTS}    ${US07_12_TOTAL}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    Ouvrir Le Tableau De Bord
    Ouvrir Le Détail De La Réservation
    Vérifier Le Détail Après Le Paiement    ${US07_12_NUITS}    ${US07_12_NETTOYAGE}    ${US07_12_DEPOT}    ${US07_12_IMPOTS}    ${US07_12_TOTAL}

US07-13 Calculer Le Prix D'une Nuit Avec Arrondi
    [Documentation]   Cas valide avec arrondi : calculer le prix d'une nuit à 100,03 €, nettoyage 10 €, dépôt 20 € et impôts 20 % :
    ...               détail correct (100,03 € x 1 nuit = 100,03 €, nettoyage 10 €, dépôt 20 €, impôts 22,01 €) et total de 152,04 €.
    [Tags]    US07-13    MUST
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se connecter en tant que voyageur
    Ouvrir L'annonce Saint Malo
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_13}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_13}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes    ${NB_ADULTES}
    Vérifier Le Détail De La Réservation Avant De Soumettre La Réservation    ${US07_13_NUITS}    ${US07_13_NETTOYAGE}    ${US07_13_DEPOT}    ${US07_13_IMPOTS}    ${US07_13_TOTAL}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    Ouvrir Le Tableau De Bord
    Ouvrir Le Détail De La Réservation
    Vérifier Le Détail Après Le Paiement    ${US07_13_NUITS}    ${US07_13_NETTOYAGE}    ${US07_13_DEPOT}    ${US07_13_IMPOTS}    ${US07_13_TOTAL}

US07-14 Réserver Sa Propre Annonce
    [Documentation]   Représentatif invalide : tenter de réserver sa propre annonce avec son compte hôte :
    ...               la réservation est refusée avec affichage d'un message « Vous ne pouvez pas réserver
    ...               votre propre annonce. » et aucune demande n'est créée dans le tableau de bord de l'hôte.
    [Tags]    US07-14    MUST
    Se Connecter En Tant Que Hote Dénia
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_14}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_14}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Soumettre La Demande De Réservation
    Vous Ne Pouvez Pas Réserver Votre Propre Annonce
    # Vérification côté hôte : aucune demande créée pour ce séjour
    Ouvrir Le Tableau De Bord
    Aucune Demande N'est Créée Pour Le Séjour    ${debut}    ${fin}

US07-15 Réserver L'annonce D'un Autre Hôte Avec Un Compte Hôte
    [Documentation]   Cas valide : réserver l'annonce d'un autre hôte avec un compte hôte :
    ...               la demande est créée, confirmation affichée, reçue en « NOUVEAU » chez le propriétaire.
    ...               DÉFAUT DE SPÉCIFICATION : la conception ne prévoit pas où l'hôte réservant
    ...               retrouve sa demande (pas d'onglet « Voyages »). Vérification en attente du PO.
    ...               NOTE : la demande ne peut pas être annulée par l'hôte réservant ;
    ...               elle n'est donc pas annulée automatiquement en fin de test.
    ...               Dates : 1re nuit libre des mois 3 et 4 du calendrier (après un clic sur « > »),
    ...               loin des dates des autres tests (J+1 à J+28). Chaque lancement prend la nuit
    ...               libre suivante : le test peut être relancé sans conflit.
    [Tags]    US07-15    MUST    defaut-specification
    Se Connecter En Tant Que Hote Dénia
    Ouvrir L'annonce Xabia
    Ouvrir Le Calendrier De Réservation
    Afficher Les Mois Suivants
    ${debut}    ${fin}=    Trouver La Première Nuit Libre
    Cliquer Sur Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes  ${NB_ADULTES}
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    Réinitialiser Session Hôte
    Se Connecter En Tant Que Hote Xabia
    Le Nombre De Demandes Pour Le Séjour Est    ${debut}    ${fin}    1
    Vérifier Le Statut « NOUVEAU » Côté Hôte Dans Le Tableau De Bord    statut=NOUVEAU
    Vérifier Le Statut « NOUVEAU » Côté Hôte Dans Réservations    statut=NOUVEAU

US07-16 Sélectionner Une Date Dans Le Passé A J-5 Comme Jour D'arrivée
    [Documentation]   Représentatif invalide : sélectionner une date d'arrivée passée (J-5) :
    ...               le jour est non sélectionnable, le champ « Début » reste vide.
    [Tags]    US07-16    MUST
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_PASSEE}
    Sélectionner La Date D'arrivée    ${debut}
    La Date D'arrivée N'est Pas Sélectionnable


US07-17 Sélectionner Une Date Dans Le Passé A J-1 Comme Jour D'arrivée
    [Documentation]   Limite invalide : sélectionner une date d'arrivée passée (J-1) :
    ...               le jour est non sélectionnable, le champ « Début » reste vide.
    [Tags]    US07-17    MUST
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_VEILLE}
    Sélectionner La Date D'arrivée    ${debut}
    La Date D'arrivée N'est Pas Sélectionnable

US07-18 Sélectionner La Date Du Jour Comme Jour D'arrivée
    [Documentation]   Limite valide : sélectionner la date du jour (J0) comme date d'arrivée :
    ...               le jour est sélectionnable, le champ « Début » est rempli.
    [Tags]    US07-18    MUST
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_AUJOURDHUI}
    Sélectionner La Date D'arrivée    ${debut}
    La Date D'arrivée Est Sélectionnable

US07-19 Sélectionner La Date De Demain (J+1) Comme Jour D'arrivée
    [Documentation]   Limite valide : sélectionner une date d'arrivée J+1  sur une annonce libre, 
    ...               avec une date de départ et des voyageurs valides : le jour est sélectionnable
    [Tags]    US07-19    MUST
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_DEMAIN}
    ${fin}=    Calculer Date    ${JOUR_DEPART_DEMAIN} 
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes   ${NB_ADULTES}
    Le Bouton De Demande Est Activé

US07-20 Sélectionner Une Date De Départ 3 Jours Avant L'arrivée
    [Documentation]   Représentatif invalide : sélectionner une date de départ 3 jours avant l'arrivée :
    ...               affichage d'un message « La date de départ doit être supérieure à la date d'arrivée »
    ...               aucun total affiché et bouton "Demande de réservation" désactivé.
    ...               ANOMALIE : un total est affiché malgré les dates invalides
    ...               (ex. arrivée 2026-12-22, départ 2026-12-18 : total 1 396,00 €).
    ...               NOTE (après correction) : retirer le tag « anomalie ».
    [Tags]    US07-20    MUST    Anomalie
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_20}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_20}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    La Date De Départ Doit Etre Supérieure A La Date D'arrivée
    Le Bouton De Demande Est Désactivé
    Aucun Total N'est Affiché

US07-21 Sélectionner Une Date De Départ La Veille De L'arrivée
    [Documentation]   Limite invalide : sélectionner une date de départ la veille de l'arrivée :
    ...               affichage d'un message « La date de départ doit être supérieure à la date d'arrivée »
    ...               aucun total affiché et bouton "Demande de réservation" désactivé.
    ...               ANOMALIE : un total est affiché malgré les dates invalides.
    ...               NOTE (après correction) : retirer le tag « anomalie ».
    [Tags]    US07-21    MUST    anomalie
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_21}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_21}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    La Date De Départ Doit Etre Supérieure A La Date D'arrivée
    Le Bouton De Demande Est Désactivé
    Aucun Total N'est Affiché

US07-22 Sélectionner Une Date De Départ Egale A L'arrivée
    [Documentation]   Limite invalide : sélectionner une date de départ égale à l'arrivée :
    ...               affichage d'un message « La date de départ doit être supérieure à la date d'arrivée »
    ...               aucun total affiché et bouton "Demande de réservation" désactivé.
    ...               ANOMALIE : un total est affiché malgré les dates invalides.
    ...               NOTE (après correction) : retirer le tag « anomalie ».
    [Tags]    US07-22    MUST    anomalie
    Se connecter en tant que voyageur
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_22}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_22}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    La Date De Départ Doit Etre Supérieure A La Date D'arrivée
    Le Bouton De Demande Est Désactivé
    Aucun Total N'est Affiché

US07-23 Sélectionner 2 Adultes et 0 Enfant
    [Documentation]   Limite valide : sur une annonce de capacité 2, sélectionner 2 adultes et 0 enfant :
    ...               la sélection est acceptée, le nombre de voyageurs vaut 2.
    [Tags]    US07-23    MUST
    Se connecter en tant que voyageur
    Ouvrir L'annonce Saint Malo
    Renseigner le Nombre De Voyageurs Adultes    2
    Verifier Valeur Champ    ${CHAMP_VOYAGEURS_RESA}    2

US07-24 Sélectionner 1 Adulte Et 1 Enfant
    [Documentation]   Limite valide : sur une annonce de capacité 2, sélectionner 1 adulte et 1 enfant :
    ...               la sélection est acceptée, le nombre de voyageurs vaut 2.
    [Tags]    US07-24    MUST
    Se connecter en tant que voyageur
    Ouvrir L'annonce Saint Malo
    Renseigner le Nombre De Voyageurs Adultes    1
    Renseigner le Nombre De Voyageurs Enfants    1
    Verifier Valeur Champ    ${CHAMP_VOYAGEURS_RESA}    2

US07-25 Tenter De Sélectionner Un 3e Adulte
    [Documentation]   Limite invalide : sur une annonce de capacité 2 avec 2 adultes choisis, les boutons
    ...               « + » Adultes et « + » Enfants sont désactivés (curseur « interdit », le clic ne change
    ...               pas le nombre de voyageurs) : l'ajout d'un 3e voyageur est impossible, le nombre
    ...               de voyageurs reste à 2.
    ...               Le site n'affiche pas de bouton grisé : le test vérifie seulement que le clic sur « + »
    ...               ne change pas le nombre de voyageurs.
    [Tags]    US07-25    MUST
    Se connecter en tant que voyageur
    Ouvrir L'annonce Saint Malo
    Renseigner le Nombre De Voyageurs Adultes    2
    Verifier Valeur Champ    ${CHAMP_VOYAGEURS_RESA}    2
    # Capacité atteinte : un clic de plus sur « + » ne doit rien changer
    Renseigner le Nombre De Voyageurs Adultes    1
    Verifier Valeur Champ    ${CHAMP_VOYAGEURS_RESA}    2
    Renseigner le Nombre De Voyageurs Enfants    1
    Verifier Valeur Champ    ${CHAMP_VOYAGEURS_RESA}    2

US07-26 Tenter De Sélectionner 1 Adulte Et 2 Enfants
    [Documentation]   Limite invalide : sur une annonce de capacité 2 avec 1 adulte et 1 enfant choisis,
    ...               le bouton « + » Enfants est désactivé (curseur « interdit », le clic ne change pas
    ...               le nombre de voyageurs) : l'ajout d'un 2e enfant est impossible, le nombre
    ...               de voyageurs reste à 2.
    ...               Le site n'affiche pas de bouton grisé : le test vérifie seulement que le clic sur « + »
    ...               ne change pas le nombre de voyageurs.
    [Tags]    US07-26    MUST
    Se connecter en tant que voyageur
    Ouvrir L'annonce Saint Malo
    Renseigner le Nombre De Voyageurs Adultes    1
    Renseigner le Nombre De Voyageurs Enfants    1
    Verifier Valeur Champ    ${CHAMP_VOYAGEURS_RESA}    2
    # Capacité atteinte : un clic de plus sur « + » Enfants ne doit rien changer
    Renseigner le Nombre De Voyageurs Enfants    1
    Verifier Valeur Champ    ${CHAMP_VOYAGEURS_RESA}    2

US07-27 Tenter Une Réservation Sans Etre Connecté
    [Documentation]   Représentatif : Saisir des dates et voyageurs valides sans être connecté, puis cliquer sur 
    ...               « Demande de réservation » : fenêtre Connexion/Inscription affichée, aucune réservation ni message créé
    [Tags]    US07-27    SHOULD
    Ouvrir L'annonce Denia
    ${debut}=    Calculer Date    ${JOUR_ARRIVEE_US07_27}
    ${fin}=      Calculer Date    ${JOUR_DEPART_US07_27}
    Renseigner Les Dates Du Séjour    ${debut}    ${fin}
    Les Dates Sont Disponibles
    Renseigner le Nombre De Voyageurs Adultes    ${NB_ADULTES}
    Soumettre La Demande De Réservation
    La Non Confirmation De Demande Est Affichée

US07-28 Tenter Une Réservation Avec Dates D'Arrivée Et De Départ Vides
    [Documentation]   Représentatif :  laisser les deux dates vides : le message « Veuillez choisir les dates » s'affiche et 
    ...               aucune demande crééE
    ...               ANOMALIE : Un autre message s'affiche « Vos dates ne sont pas disponible »
    ...               NOTE (après correction) : retirer le tag « anomalie »
    [Tags]    US07-28    SHOULD    Anomalie
    Se Connecter En Tant Que Voyageur  
    Ouvrir L'annonce Denia
    Soumettre La Demande De Réservation
    Le Message Dates Manquantes Est Affiché

US07-29 Tenter Une Réservation Avec Date De Départ Vide
    [Documentation]   Cas partiellement renseigné :   laisser uniquement la date de départ vide : le message « Veuillez choisir les dates » s'affiche et 
    ...               aucune demande crééE
    ...               ANOMALIE : Un autre message s'affiche « Vos dates ne sont pas disponible »
    ...               NOTE (après correction) : retirer le tag « anomalie »
    [Tags]    US07-29    SHOULD    Anomalie
    Se Connecter En Tant Que Voyageur  
    Ouvrir L'annonce Denia
    ${début}=    Calculer Date    ${JOUR_ARRIVEE_US07_29}
    Sélectionner La Date D'arrivée    ${début}
    Fermer Le Calendrier
    Soumettre La Demande De Réservation
    Le Message Dates Manquantes Est Affiché

US07-30 Tenter De Sélectionner 0 Adulte Et 1 Enfants
    [Documentation]   Représentatif et limite invalide : sélectionner 0 adulte et 1 enfant : Le message « Au moins un adulte est requis » s'affiche et aucune demande créée
    ...               ANOMALIE : Un autre message s'affiche « Vos dates ne sont pas disponible »
    ...               NOTE (après correction) : retirer le tag « anomalie »
    [Tags]    US07-30    SHOULD    Anomalie
    Se Connecter En Tant Que Voyageur  
    Ouvrir L'annonce Denia
    ${début}    Calculer Date    ${JOUR_ARRIVEE_US07_30}
    ${fin}    Calculer Date    ${JOUR_DEPART_US07_30}
    Renseigner Les Dates Du Séjour    ${début}    ${fin}
    Renseigner le Nombre De Voyageurs Enfants    1
    Le Message Adulte Requis Est Affiché

US07-31 Envoyer Une Demande Avec 1 Adulte Et 0 Enfant
    [Documentation]   Limite valide : envoyer une demande avec 1 adulte et 0 enfant : demande créée et confirmation affichée
    [Tags]    US07-31    SHOULD    
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se Connecter En Tant Que Voyageur  
    Ouvrir L'annonce Denia
    ${début}=    Calculer Date    ${JOUR_ARRIVEE_US07_31}
    ${fin} =   Calculer Date    ${JOUR_DEPART_US07_31}
    Renseigner Les Dates Du Séjour    ${début}    ${fin}
    Renseigner le Nombre De Voyageurs Adultes    1
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    Ouvrir Le Tableau De Bord
    Vérifier Le Statut « À L'ÉTUDE » Côté Voyageur    statut=À L'ÉTUDE
    Ouvrir Le Détail De La Réservation
    Vérifier Le Séjour De La Réservation    ${début}    ${fin}    ${NB_NUITS}    1
    Réinitialiser Session Voyageurs
    Se Connecter En Tant Que Hote Dénia
    Vérifier Le Statut « NOUVEAU » Côté Hôte Dans Le Tableau De Bord    statut=NOUVEAU
    Vérifier Le Statut « NOUVEAU » Côté Hôte Dans Réservations   statut=NOUVEAU

US07-32 Tenter D'nvoyer Une Demande Avec 0 Adulte Et 0 Enfant
    [Documentation]   Cas invalide : sélectionner 0 adulte et 0 enfant : Un message « Veuillez choisir des voyageurs » s'affiche 
    ...               et aucune demande créée.
    [Tags]    US07-32    SHOULD  
    Se Connecter En Tant Que Voyageur  
    Ouvrir L'annonce Denia
    ${début}=    Calculer Date    ${JOUR_ARRIVEE_US07_32}
    ${fin} =   Calculer Date    ${JOUR_DEPART_US07_32}
    Renseigner Les Dates Du Séjour    ${début}    ${fin}
    Soumettre La Demande De Réservation
    Le Message Voyageurs Requis Est Affiché

US07-33 Envoyer Une Demande Avec 1 Animal et 1 adulte
     [Documentation]    Représentatif et limite valide : sélectionner 1 animal sur une annonce acceptant les animaux :
    ...                 champ visible, demande créée et nombre d'animaux enregistré égal à 1.
    ...                 ANOMALIE : le sélecteur de voyageurs ne propose que « Adultes » et « Enfants » :
    ...                 aucun champ « Animaux », alors que l'annonce accepte les animaux.
    ...                 NOTE (après correction) : relever avec Selenium IDE le localisateur du bouton « + » Animaux,
    ...                 compléter le test (1 adulte + 1 animal, envoi, vérification de la demande), rétablir le teardown 
    ...                 d'annulation et retirer le tag « anomalie ».
    [Tags]    US07-33    SHOULD    Anomalie
    Se Connecter En Tant Que Voyageur  
    Ouvrir L'annonce Denia
    ${début}=    Calculer Date    ${JOUR_ARRIVEE_US07_33}
    ${fin} =   Calculer Date    ${JOUR_DEPART_US07_33}
    Renseigner Les Dates Du Séjour    ${début}    ${fin}
    Renseigner le Nombre De Voyageurs Adultes    2
    Le Champ Animaux Est Proposé

US07-34 Envoyer Une Demande Avec 0 Animal Et 1 Adulte
    [Documentation]    Limite valide : envoyer une demande avec 1 adulte et 0 animal sur une annonce acceptant les animaux :
    ...                demande créée et colonne « Animaux domestiques » à « Non » dans le tableau de bord voyageur.
    ...                ANOMALIE : la colonne affiche « Oui » alors qu'aucun animal n'a été déclaré
    ...                (le formulaire ne propose pas de champ « Animaux »).
    [Tags]    US07-34    SHOULD    anomalie
    [Teardown]    Annuler La Demande Créée Par Le Test
    Se Connecter En Tant Que Voyageur
    Ouvrir L'annonce Denia
    ${début}=    Calculer Date    ${JOUR_ARRIVEE_US07_34}
    ${fin}=    Calculer Date    ${JOUR_DEPART_US07_34}
    Renseigner Les Dates Du Séjour    ${début}    ${fin}
    Renseigner le Nombre De Voyageurs Adultes    1
    Soumettre La Demande De Réservation
    La Confirmation De Demande Est Affichée
    Ouvrir Le Tableau De Bord
    Vérifier Les Animaux De La Réservation    Non

US07-35 Vérifier L'Absence Du Champ "Animaux" Pour Une Annonce N'acceptant Pas Les Animaux
    [Documentation]    Cas invalide : ouvrir le sélecteur de voyageurs d'une annonce n'acceptant pas les animaux : 
    ...                champ « Animaux domestiques » absent et sélection impossible.
    [Tags]    US07-35    SHOULD
    Se Connecter En Tant Que Voyageur
    Ouvrir L'annonce Saint Malo
    Le Champ Animaux N'est Pas Proposé



