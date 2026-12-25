*** Settings ***
Library     SeleniumLibrary
Library     String
Library     DateTime
Resource    variables.resource

*** Variables ***

${BOUTON_OUVRIR_FORMULAIRE}    xpath=//button[@id='trigger-overlay-booking-form']
${CHAMP_DEBUT_RESA}    css=.block-body-sidebar .search-date-range-arrive > .form-control    
${CHAMP_FIN_RESA}        css=.block-body-sidebar .search-date-range-depart > .form-control
# Jour du calendrier de la barre latérale ; {date} est remplacé par une date AAAA-MM-JJ
${JOUR_CALENDRIER_RESA}    css:.block-body-sidebar li[data-formatted-date='{date}']
${BOUTON_MOIS_SUIVANTS_RESA}    css=.block-body-sidebar > #single-listing-date-range > #single-booking-search-calendar .listing-cal-next
# 1er jour libre (« day-available ») parmi les mois affichés du calendrier de la barre latérale
${PREMIER_JOUR_LIBRE_RESA}    xpath=(//div[contains(@class,'block-body-sidebar')]//div[contains(@class,'single-listing-calendar-wrap') and not(contains(@style,'none'))]//li[contains(@class,'day-available')])[1]
${CHAMP_VOYAGEURS_RESA}    css=.block-body-sidebar input[name='guests']
# Jour libre du calendrier (classe « day-available ») ; {date} est remplacé par une date AAAA-MM-JJ
${JOUR_LIBRE_RESA}    css:.block-body-sidebar li.day-available[data-formatted-date='{date}']
${BOUTON_ADULTE_PLUS_RESA}    css=.sidebar-booking-module-body:nth-child(2) .adult_plus > .fa
${BOUTON_ADULTE_MOINS_RESA}    css=.sidebar-booking-module-body:nth-child(2) .adult_minus > .fa
${BOUTON_ENFANT_PLUS_RESA}    css=.sidebar-booking-module-body:nth-child(2) .child_plus > .fa
${BOUTON_ENFANT_MOINS_RESA}    css=.sidebar-booking-module-body:nth-child(2) .child_minus > .fa
${BOUTON_APPLIQUER_RESA}    css=.sidebar-booking-module-body:nth-child(2) .guest-apply-btn > .btn
${SELECTEUR_VOYAGEURS_RESA}    css=.sidebar-booking-module-body:nth-child(2)
${NB_ADULTES}                     2
${CHAMP_MESSAGE_RESA}    xpath=//textarea[@name='guest_message']
${MESSAGE_DATES_DISPONIBLES}    css:.homey_notification .notify.text-success
${MESSAGE_DATES_SUPERIEURE}    css=.block-body-sidebar > .notify
${LIEN_VOIR_DETAIL}    css=.block-body-sidebar > #homey_booking_cost .payment-list-detail-btn
${BOUTON_ENVOYER_DEMANDE}    css=#request_for_reservation
${MESSAGE_DEMANDE_ENVOYEE}    css:.homey_notification .notify.text-success
${MESSAGE_DATES_INDISPONIBLE}    css=.block-body-sidebar > .notify.text-danger
${MESSAGE_RESERVATION_IMPOSSIBLE}    css=.btn-danger-outlined
${MESSAGE_DEMANDE_NON_CONNECTE}    css=.btn-danger-outlined
${MESSAGE_DATES_MANQUANTES}    css=.block-body-sidebar > .notify
${MESSAGE_ADULTE_REQUIS}    css=.block-body-sidebar > .notify 
${MESSAGE_VOYAGEURS_REQUIS}    css=.btn-danger-outlined
${BOUTON_FERMETURE_FORMULAIRE_RESA}    css=.overlay-booking-module-close
${TOTAL}    css=.block-body-sidebar > #homey_booking_cost .pull-right > .payment-list-price-detail-total-price
# « nuit » sans s : trouve « 80€ x 1 nuit » comme « 80€ x 2 nuits »
${MONTANT_NUITS}        xpath=//div[@id='collapseExample']//li[contains(.,'nuit')]/span
${MONTANT_NETTOYAGE}    xpath=//div[@id='collapseExample']//li[contains(.,'Frais de nettoyage')]/span
${MONTANT_DEPOT}        xpath=//div[@id='collapseExample']//li[contains(.,'Dépôt de garantie')]/span
${MONTANT_IMPOTS}       xpath=//div[@id='collapseExample']//li[contains(.,'Impôts 20%')]/span
${MONTANT_TOTAL}        xpath=//div[@id='collapseExample']//li[contains(.,'Paiement dû')]/span



*** Keywords ***
Ouvrir L'annonce Denia
    Go To       ${URL_LOGEMENT_DENIA}

Ouvrir L'annonce Xabia
    Go To    ${URL_LOGEMENT_XABIA}

Ouvrir L'annonce Saint Malo
    Go To    ${URL_LOGEMENT_SAINTMALO}

Renseigner Les Dates Du Séjour
    [Arguments]    ${debut}    ${fin}
    Ouvrir Le Calendrier De Réservation
    Cliquer Sur Les Dates Du Séjour    ${debut}    ${fin}

Ouvrir Le Calendrier De Réservation
    Click Element    ${CHAMP_DEBUT_RESA}

# Clique sur « > » : affiche les deux mois suivants
Afficher Les Mois Suivants
    Wait Until Element Is Visible    ${BOUTON_MOIS_SUIVANTS_RESA}    timeout=10s
    Click Element    ${BOUTON_MOIS_SUIVANTS_RESA}

# Retourne la 1re nuit libre affichée : arrivée = 1er jour libre, départ = le lendemain
Trouver La Première Nuit Libre
    Wait Until Element Is Visible    ${PREMIER_JOUR_LIBRE_RESA}    timeout=10s
    ${debut}=    Get Element Attribute    ${PREMIER_JOUR_LIBRE_RESA}    data-formatted-date
    ${fin}=      Add Time To Date    ${debut}    1 day    result_format=%Y-%m-%d
    RETURN    ${debut}    ${fin}

# Cherche, à partir de J+1, la 1re période dont toutes les nuits sont libres (classe « day-available »).
# Évite les dates déjà prises par une demande en attente. Retourne l'arrivée et le départ.
Trouver Une Période Libre
    [Arguments]    ${nb_nuits}
    FOR    ${jour}    IN RANGE    1    30
        ${debut}=    Get Current Date    increment=${jour} days    result_format=%Y-%m-%d
        ${fin}=      Add Time To Date    ${debut}    ${nb_nuits} days    result_format=%Y-%m-%d
        ${libre}=    Les Nuits Sont Libres    ${debut}    ${nb_nuits}
        IF    ${libre}    RETURN    ${debut}    ${fin}
    END
    Fail    Aucune période libre de ${nb_nuits} nuit(s) dans les 30 prochains jours.

# Retourne True si chaque nuit de la période est libre dans le calendrier
Les Nuits Sont Libres
    [Arguments]    ${debut}    ${nb_nuits}
    FOR    ${i}    IN RANGE    ${nb_nuits}
        ${nuit}=    Add Time To Date    ${debut}    ${i} days    result_format=%Y-%m-%d
        ${jour_libre}=    Format String    ${JOUR_LIBRE_RESA}    date=${nuit}
        ${nb}=    Get Element Count    ${jour_libre}
        IF    ${nb} == 0    RETURN    ${False}
    END
    RETURN    ${True}

Cliquer Sur Les Dates Du Séjour
    [Arguments]    ${debut}    ${fin}
    ${jour_debut}=    Format String    ${JOUR_CALENDRIER_RESA}    date=${debut}
    ${jour_fin}=      Format String    ${JOUR_CALENDRIER_RESA}    date=${fin}
    Wait Until Element Is Visible    ${jour_debut}    timeout=10s
    Click Element    ${jour_debut}
    Click Element    ${jour_fin}

Les Dates Sont Disponibles
    Wait Until Element Contains    ${MESSAGE_DATES_DISPONIBLES}    ${TEXTE_DISPONIBILITE}    timeout=10s

Les Dates Sont Indisponibles
    Wait Until Element Contains    ${MESSAGE_DATES_INDISPONIBLE}    ${TEXTE_INDISPONIBILITE}    timeout=10s

La Date De Départ Doit Etre Supérieure A La Date D'arrivée
    Wait Until Element Contains    ${MESSAGE_DATES_SUPERIEURE}    ${TEXTE_DATES_SUPERIEURE}    timeout=10s

Vous Ne Pouvez Pas Réserver Votre Propre Annonce
    Wait Until Element Contains    ${MESSAGE_RESERVATION_IMPOSSIBLE}    ${TEXTE_IMPOSSIBILITE}    timeout=10s
# Le jour cliqué en départ est désactivé dans le calendrier (curseur « interdit ») : le champ Fin reste vide.
La Date De Départ N'est Pas Sélectionnable
    ${valeur_fin}=    Get Value    ${CHAMP_FIN_RESA}
    Should Be Empty    ${valeur_fin}    msg=La date de départ a été acceptée alors que le jour devrait être désactivé.

# Ouvre le calendrier et clique uniquement sur le jour d'arrivée
Sélectionner La Date D'arrivée
    [Arguments]    ${debut}
    ${jour_debut}=    Format String    ${JOUR_CALENDRIER_RESA}    date=${debut}
    Click Element    ${CHAMP_DEBUT_RESA}
    Wait Until Element Is Visible    ${jour_debut}    timeout=10s
    Click Element    ${jour_debut}

Sélectionner La Date De Départ
    [Arguments]    ${fin}
    ${jour_fin}=    Format String    ${JOUR_CALENDRIER_RESA}    date=${fin}
    Click Element    ${CHAMP_FIN_RESA}
    Wait Until Element Is Visible    ${jour_fin}    timeout=10s
    Click Element    ${jour_fin}

# Le jour cliqué en arrivée est désactivé dans le calendrier (curseur « interdit ») : le champ Début reste vide.
La Date D'arrivée N'est Pas Sélectionnable
    ${valeur_debut}=    Get Value    ${CHAMP_DEBUT_RESA}
    Should Be Empty    ${valeur_debut}    msg=La date d'arrivée a été acceptée alors que le jour devrait être désactivé.

# Le jour cliqué en arrivée est accepté : le champ Début est rempli.
La Date D'arrivée Est Sélectionnable
    ${valeur_debut}=    Get Value    ${CHAMP_DEBUT_RESA}
    Should Not Be Empty    ${valeur_debut}    msg=La date d'arrivée n'a pas été acceptée alors qu'elle devrait être sélectionnable.

# Le calendrier reste ouvert après une seule date et cache le bouton « Demande de réservation » :
# on passe au champ Voyageurs avec Tab, puis « Appliquer » ferme le calendrier.
Fermer Le Calendrier
    Press Keys    None    TAB    TAB    TAB
    Click Element    ${BOUTON_APPLIQUER_RESA}

Renseigner le Nombre De Voyageurs Adultes
    [Arguments]    ${nombre}
    Wait Until Element Is Visible    ${CHAMP_VOYAGEURS_RESA}    timeout=10s
    Click Element    ${CHAMP_VOYAGEURS_RESA}
    FOR    ${i}    IN RANGE    ${nombre}
        Click Element    ${BOUTON_ADULTE_PLUS_RESA}
    END
    Click Element    ${BOUTON_APPLIQUER_RESA}

Renseigner le Nombre De Voyageurs Enfants
    [Arguments]    ${nombre}
    Wait Until Element Is Visible    ${CHAMP_VOYAGEURS_RESA}    timeout=10s
    Click Element    ${CHAMP_VOYAGEURS_RESA}
    FOR    ${i}    IN RANGE    ${nombre}
        Click Element    ${BOUTON_ENFANT_PLUS_RESA}
    END
    Click Element    ${BOUTON_APPLIQUER_RESA}

# Ouvre le sélecteur de voyageurs et vérifie qu'il propose un champ « Animaux ».
# La vérification « Adultes » prouve d'abord que le bon bloc est ouvert.
Le Champ Animaux Est Proposé
    Click Element    ${CHAMP_VOYAGEURS_RESA}
    Wait Until Element Is Visible    ${BOUTON_APPLIQUER_RESA}    timeout=10s
    Element Should Contain    ${SELECTEUR_VOYAGEURS_RESA}    Adultes
    Element Should Contain    ${SELECTEUR_VOYAGEURS_RESA}    Animaux

Le Champ Animaux N'est Pas Proposé
    Click Element    ${CHAMP_VOYAGEURS_RESA}
    Wait Until Element Is Visible    ${BOUTON_APPLIQUER_RESA}    timeout=10s
    Element Should Contain    ${SELECTEUR_VOYAGEURS_RESA}    Adultes
    Element Should Not Contain    ${SELECTEUR_VOYAGEURS_RESA}    Animaux


# Clique ${nombre} fois sur le bouton « - » des adultes
Retirer Des Voyageurs Adultes
    [Arguments]    ${nombre}
    Wait Until Element Is Visible    ${CHAMP_VOYAGEURS_RESA}    timeout=10s
    Click Element    ${CHAMP_VOYAGEURS_RESA}
    FOR    ${i}    IN RANGE    ${nombre}
        Click Element    ${BOUTON_ADULTE_MOINS_RESA}
    END
    Click Element    ${BOUTON_APPLIQUER_RESA}

# Clique ${nombre} fois sur le bouton « - » des enfants
Retirer Des Voyageurs Enfants
    [Arguments]    ${nombre}
    Wait Until Element Is Visible    ${CHAMP_VOYAGEURS_RESA}    timeout=10s
    Click Element    ${CHAMP_VOYAGEURS_RESA}
    FOR    ${i}    IN RANGE    ${nombre}
        Click Element    ${BOUTON_ENFANT_MOINS_RESA}
    END
    Click Element    ${BOUTON_APPLIQUER_RESA}

Saisir Un Message A L'hôte
    [Arguments]    ${message}
    Wait Until Element Is Visible    ${CHAMP_MESSAGE_RESA}    timeout=10s    
    Input Text    ${CHAMP_MESSAGE_RESA}    ${message}


Vérifier Le Détail De La Réservation Avant De Soumettre La Réservation
    [Arguments]    ${nuits}    ${nettoyage}    ${depot}    ${impots}    ${total}
    # Le bloc de prix apparaît après le calcul de Homey : attendre le lien avant de cliquer
    Wait Until Element Is Visible    ${LIEN_VOIR_DETAIL}    timeout=10s
    Click Element    ${LIEN_VOIR_DETAIL}
    # Le détail s'ouvre progressivement : attendre la dernière ligne, pas la première
    Wait Until Element Is Visible    ${MONTANT_TOTAL}    timeout=10s
    Element Text Should Be    ${MONTANT_NUITS}        ${nuits}
    Element Text Should Be    ${MONTANT_NETTOYAGE}    ${nettoyage}
    Element Text Should Be    ${MONTANT_DEPOT}        ${depot}
    Element Text Should Be    ${MONTANT_IMPOTS}       ${impots}
    Element Text Should Be    ${MONTANT_TOTAL}        ${total}

Aucun Total N'est Affiché
    Element Should Not Be Visible    ${TOTAL}

Soumettre La Demande De Réservation
    Click Button    ${BOUTON_ENVOYER_DEMANDE}

Le Bouton De Demande Est Désactivé
    Element Should Be Disabled    ${BOUTON_ENVOYER_DEMANDE}

Le Bouton De Demande Est Activé
    Element Should Be Enabled    ${BOUTON_ENVOYER_DEMANDE}

La Confirmation De Demande Est Affichée
    Wait Until Element Is Visible    ${MESSAGE_DEMANDE_ENVOYEE}    timeout=10s
    Wait Until Element Contains    ${MESSAGE_DEMANDE_ENVOYEE}    ${TEXTE_CONFIRMATION}    timeout=10s

La Non Confirmation De Demande Est Affichée
    Wait Until Element Is Visible    ${MESSAGE_DEMANDE_NON_CONNECTE}    timeout=10s
    Wait Until Element Contains    ${MESSAGE_DEMANDE_NON_CONNECTE}    ${TEXTE_NON_CONNECTE}    timeout=10s

Le Message Dates Manquantes Est Affiché
    Wait Until Element Is Visible    ${MESSAGE_DATES_MANQUANTES}    timeout=10s   
    Wait Until Element Contains     ${MESSAGE_DATES_MANQUANTES}    ${TEXTE_DATES_MANQUANTES}    timeout=10s

Le Message Adulte Requis Est Affiché
    Wait Until Element Is Visible    ${MESSAGE_ADULTE_REQUIS}    timeout=10s   
    Wait Until Element Contains     ${MESSAGE_ADULTE_REQUIS}    ${TEXTE_ADULTES_REQUIS}    timeout=10s

Le Message Voyageurs Requis Est Affiché
    Wait Until Element Is Visible    ${MESSAGE_VOYAGEURS_REQUIS}    timeout=10s   
    Wait Until Element Contains     ${MESSAGE_VOYAGEURS_REQUIS}    ${TEXTE_VOYAGEURS_REQUIS}    timeout=10s

# Ferme la modale de réservation si elle est ouverte (mode mobile uniquement ; absente en desktop)
Fermer Le Formulaire De Reservation
    ${overlay_visible}=    Run Keyword And Return Status    Element Should Be Visible    ${BOUTON_FERMETURE_FORMULAIRE_RESA}
    IF    ${overlay_visible}
        Click Element    ${BOUTON_FERMETURE_FORMULAIRE_RESA}
    END

Affichage De La Page D'Annonce
    Location Should Be    ${URL_LOGEMENT_DENIA}




    
