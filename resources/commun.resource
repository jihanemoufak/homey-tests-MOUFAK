*** Settings ***
Library     SeleniumLibrary
Library     DateTime
Resource    variables.resource
Resource    connexion.resource
Resource    espace_voyageur.resource

*** Variables ***
${BOUTON_MENU_COMPTE}    css=.account-loggedin
${TABLEAU_DE_BORD}     css=.account-dropdown li:nth-child(1) > a

*** Keywords ***
# =============================================================================
# NAVIGATEUR
# =============================================================================

# Précondition : ouvre Homey dans le navigateur cible
# Une nouvelle tentative est faite si le navigateur ne démarre pas (instabilité du pilote)
Ouvrir Homey
    Wait Until Keyword Succeeds    2x    3s    Open Browser    ${URL}    ${BROWSER}
    Set Window Size    1920    1032
        ${largeur}    ${hauteur}=    Get Window Size
    Log    Taille réelle de la fenêtre : ${largeur} x ${hauteur}

# Postcondition : ferme tous les navigateurs ouverts par le test
Fermer Le Navigateur
    Close All Browsers

# Postcondition : annule la demande créée par le test dans un navigateur neuf (déconnecté),
# puis ferme le navigateur.
Annuler La Demande Créée Par Le Test
    Fermer Le Navigateur
    Ouvrir Homey
    Se Connecter En Tant Que Voyageur
    Annuler Une Demande de Réservation "En attente"
    Fermer Le Navigateur

# =============================================================================
# OUTILS (indépendants d'une page)
# =============================================================================

# Retourne la date du jour + N jours au format AAAA-MM-JJ
Calculer Date
    [Arguments]    ${jours}
    ${date}=    Get Current Date    increment=${jours} days    result_format=%Y-%m-%d
    RETURN    ${date}

# L'URL contient le paramètre attendu, ex. city=bordeaux
Verifier Url Contient Critere
    [Arguments]    ${valeur}
    ${url}=    Get Location
    Should Contain    ${url}    ${valeur}    ignore_case=True

# Compare la valeur affichée dans un champ à la valeur attendue (rappel des critères)
Verifier Valeur Champ
    [Arguments]    ${localisateur}    ${attendu}
    ${valeur}=    Get Value    ${localisateur}
    Should Be Equal    ${valeur}    ${attendu}

# Ouvre le tableau de bord depuis le menu compte (voyageur ou hôte)
Ouvrir Le Tableau De Bord
    Sleep    2s
    Wait Until Element Is Visible    ${BOUTON_MENU_COMPTE}    timeout=15s
    Mouse Over    ${BOUTON_MENU_COMPTE}
    Wait Until Element Is Visible    ${TABLEAU_DE_BORD}    timeout=15s
    Click Element    ${TABLEAU_DE_BORD}
