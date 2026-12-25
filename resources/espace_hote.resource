*** Settings ***
Library     SeleniumLibrary
Resource    variables.resource

*** Variables ***
${TEXTE_STATUT_RESA_HOTE}    xpath=//span[contains(.,'NOUVEAU')]
${LIEN_SE_DECONNECTER_HOTE}    css=.account-dropdown li:nth-child(10) > a
${CONSULTER_MESSAGE_HOTE}    css=.table-row:nth-child(1) .btn-action:nth-child(2)
${TEXTE_MESSAGE_RECU}    css=.media-body > p
# Ligne du tableau des demandes : « tbody tr » (la classe « table-row » n'existe pas chez tous les hôtes, ex. Xabia)
${LIGNE_DEMANDE_HOTE}    css=tbody tr
${ONGLET_RESERVATIONS}    xpath=(//a[contains(text(),'Réservations')])[3]

*** Keywords ***
Vérifier Le Statut « NOUVEAU » Côté Hôte Dans Le Tableau De Bord
    [Arguments]    ${statut}
    Wait Until Element Is Visible    ${TEXTE_STATUT_RESA_HOTE}    timeout=10s
    Element Text Should Be    ${TEXTE_STATUT_RESA_HOTE}    ${statut}

Vérifier Le Statut « NOUVEAU » Côté Hôte Dans Réservations
    [Arguments]    ${statut}
    Click Element   ${ONGLET_RESERVATIONS}
    Wait Until Element Is Visible    ${TEXTE_STATUT_RESA_HOTE}    timeout=10s
    Element Text Should Be    ${TEXTE_STATUT_RESA_HOTE}    ${statut}

# Compte les demandes « NOUVEAU » dont l'arrivée ET le départ correspondent, sur une même ligne du tableau hôte.
# Les demandes annulées (statut « ANNULÉ ») restent affichées : elles ne sont pas comptées.
Le Nombre De Demandes Pour Le Séjour Est
    [Arguments]    ${date_arrivee}    ${date_depart}    ${nb_attendu}
    Wait Until Element Is Visible    ${LIGNE_DEMANDE_HOTE}    timeout=10s
    ${nb}=    Get Element Count
    ...    xpath=//tr[td[6][contains(.,'${date_arrivee}')] and td[7][contains(.,'${date_depart}')] and .//span[contains(.,'NOUVEAU')]]
    Should Be Equal As Integers    ${nb}    ${nb_attendu}

Consulter Le Message Côté Hôte
    Click Element    ${CONSULTER_MESSAGE_HOTE}    

Le Message Reçu Contient
    [Arguments]    ${message_attendu}
    Element Text Should Be    ${TEXTE_MESSAGE_RECU}    ${message_attendu}

Aucune Demande N'est Créée Pour Le Séjour
    [Arguments]    ${date_arrivee}    ${date_depart}
    Wait Until Location Contains    dashboard    timeout=10s
    Page Should Not Contain Element    xpath=//tr[td[6][contains(.,'${date_arrivee}')] and td[7][contains(.,'${date_depart}')] and .//span[contains(.,'NOUVEAU')]]