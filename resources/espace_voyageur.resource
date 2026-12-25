*** Settings ***
Library     SeleniumLibrary
Resource    variables.resource

*** Variables ***
${TEXTE_STATUT_RESA_VOYAGEURS}    css=tr:nth-child(1) .label
# 1re ligne, 9e colonne « Animaux domestiques » (avatar, ID, Statut, Date, Adresse, Arrivée, Départ, Voyageurs, Animaux)
${TEXTE_ANIMAUX_RESA_VOYAGEURS}    css=tr:nth-child(1) td:nth-child(9)
${LIEN_SE_DECONNECTER_VOYAGEURS}    css=.account-dropdown li:nth-child(8) > a
${DETAIL_RESERVATION}    css=tr:nth-child(1) .btn
# Bloc « Détails » : <li>Arrivée: <strong>2027-01-04</strong></li>
${DETAIL_ARRIVEE}       xpath=//ul[contains(@class,'detail-list')]/li[contains(.,'Arrivée')]/strong
${DETAIL_DEPART}        xpath=//ul[contains(@class,'detail-list')]/li[contains(.,'Départ')]/strong
# « nuit » et « Voyageur » sans s : trouvent le singulier (1 nuit, 1 voyageur) comme le pluriel
${DETAIL_NUITS}         xpath=//ul[contains(@class,'detail-list')]/li[contains(.,'nuit')]/strong
${DETAIL_VOYAGEURS}     xpath=//ul[contains(@class,'detail-list')]/li[contains(.,'Voyageur')]/strong
${BOUTON_DETAIL}    xpath=//a[contains(text(),'Détails')]
# « nuit » sans s : trouve « 80€ x 1 nuit » comme « 80€ x 2 nuits »
${PAIEMENT_NUITS}        xpath=//section[@id='body-area']//aside//li[contains(.,'nuit')]/span
${PAIEMENT_NETTOYAGE}    xpath=//section[@id='body-area']//aside//li[contains(.,'Frais de nettoyage')]/span
${PAIEMENT_DEPOT}        xpath=//section[@id='body-area']//aside//li[contains(.,'Dépôt de garantie')]/span
${PAIEMENT_IMPOTS}       xpath=//section[@id='body-area']//aside//li[contains(.,'Impôts 20%')]/span
${PAIEMENT_TOTAL}        xpath=//section[@id='body-area']//aside//li[contains(.,'Total')]/span
${BOUTON_ANNULER}    css=.dashboard-sidebar > #cancel-reservation-btn
${CHAMP_MOTIF_ANNULATION}    xpath=//textarea[@id='reason']
${BOUTON_SOUMETTRE_ANNULATION}    xpath=//button[@id='cancelled']
${MESSAGE_ANNULATION_CONFIRMEE}    css=.alert


*** Keywords ***
Vérifier Le Statut « À L'ÉTUDE » Côté Voyageur 
    [Arguments]    ${statut}
    Wait Until Element Is Visible    ${TEXTE_STATUT_RESA_VOYAGEURS}    timeout=10s
    Element Text Should Be    ${TEXTE_STATUT_RESA_VOYAGEURS}    ${statut}

# Vérifie la colonne « Animaux domestiques » de la demande la plus récente (Oui / Non)
Vérifier Les Animaux De La Réservation
    [Arguments]    ${animaux}
    Wait Until Element Is Visible    ${TEXTE_ANIMAUX_RESA_VOYAGEURS}    timeout=10s
    Element Text Should Be    ${TEXTE_ANIMAUX_RESA_VOYAGEURS}    ${animaux}

Ouvrir le Détail De La Réservation
    Wait Until Element Is Visible    ${DETAIL_RESERVATION}    timeout=10s
    Click Element    ${DETAIL_RESERVATION}

# La réservation affichée correspond aux dates demandées, au nombre de nuits et de voyageurs
Vérifier Le Séjour De La Réservation
    [Arguments]    ${debut}    ${fin}    ${nb_nuits}    ${nb_voyageurs}
    Wait Until Element Is Visible    ${DETAIL_ARRIVEE}    timeout=15s
    Element Text Should Be    ${DETAIL_ARRIVEE}      ${debut}
    Element Text Should Be    ${DETAIL_DEPART}       ${fin}
    Element Text Should Be    ${DETAIL_NUITS}        ${nb_nuits}
    Element Text Should Be    ${DETAIL_VOYAGEURS}    ${nb_voyageurs}

# Total = nuits + ménage + taxe (sur nuits + ménage) + dépôt de garantie, format « 1,996.00€ »
Vérifier Le Total De La Réservation Dénia
    [Arguments]    ${nb_nuits}
    ${total}=    Evaluate
    ...    (${PRIX_NUIT_DENIA} * ${nb_nuits} + ${FRAIS_MENAGE_DENIA}) * (1 + ${TAUX_TAXE_DENIA} / 100) + ${DEPOT_GARANTIE_DENIA}
    ${total_affiche}=    Evaluate    f"{${total}:,.2f}€"            # 1996.0 → « 1,996.00€ »
    Page Should Contain    ${PRIX_NUIT_DENIA}€ x ${nb_nuits} nuits         # « 250€ x 3 nuits »
    Page Should Contain    ${total_affiche}

Vérifier Le Détail Après Le Paiement
    # Arguments nommés autrement que les localisateurs : Robot ne distingue pas
    # majuscules et minuscules (${paiement_nuits} masquerait ${PAIEMENT_NUITS}).
    [Arguments]    ${nuits}    ${nettoyage}    ${depot}    ${impots}    ${total}
    Wait Until Element Is Visible    ${PAIEMENT_NUITS}    timeout=15s
    Element Text Should Be    ${PAIEMENT_NUITS}        ${nuits}
    Element Text Should Be    ${PAIEMENT_NETTOYAGE}    ${nettoyage}
    Element Text Should Be    ${PAIEMENT_DEPOT}        ${depot}
    Element Text Should Be    ${PAIEMENT_IMPOTS}       ${impots}
    Element Text Should Be    ${PAIEMENT_TOTAL}        ${total}
    

# Annule la demande la plus récente (1re ligne du tableau de bord voyageur).
# Ne fait rien si elle n'est pas annulable (déjà annulée, ou aucune demande créée par le test).
Annuler Une Demande de Réservation "En attente"
    Wait Until Element Is Visible    ${BOUTON_DETAIL}    timeout=10s
    Click Element    ${BOUTON_DETAIL}
    ${annulable}=    Run Keyword And Return Status    Wait Until Element Is Visible    ${BOUTON_ANNULER}    timeout=15s
    IF    ${annulable}
        Click Element    ${BOUTON_ANNULER}
        Wait Until Element Is Visible    ${CHAMP_MOTIF_ANNULATION}    timeout=10s
        Input Text    ${CHAMP_MOTIF_ANNULATION}    ${MOTIF_ANNULATION}
        Click Element    ${BOUTON_SOUMETTRE_ANNULATION}
        Wait Until Element Contains    ${MESSAGE_ANNULATION_CONFIRMEE}    ${TEXTE_ANNULATION}    timeout=10s
    END