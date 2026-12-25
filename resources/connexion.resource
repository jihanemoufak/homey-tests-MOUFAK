*** Settings ***
Library     SeleniumLibrary
Resource    variables.resource
Resource    commun.resource
Resource    espace_voyageur.resource
Resource    espace_hote.resource

*** Variables ***
${LIEN_SE_CONNECTER}          css:#homey_nav_sticky a[data-target='#modal-login']
${CHAMP_IDENTIFIANT}          name=username
${CHAMP_MOT_DE_PASSE}         name=password
${BOUTON_CONNEXION}           xpath=(//button[@type='submit'])[5]

*** Keywords ***
Accéder A La Page De Connexion
    Click Element    ${LIEN_SE_CONNECTER}

Saisir Le Nom d'Utilisateur
    [Arguments]    ${identifiant}
    Wait Until Element Is Visible    ${CHAMP_IDENTIFIANT}
    Input Text    ${CHAMP_IDENTIFIANT}    ${identifiant}

Saisir Le Mot De Passe
    [Arguments]    ${mot_de_passe}
    Input Password    ${CHAMP_MOT_DE_PASSE}    ${mot_de_passe}

Soumettre Le Formulaire De Connexion
    Click Button    ${BOUTON_CONNEXION}

# Le lien « Se connecter » disparaît dès le rechargement de la page : on attend
# l'apparition du menu compte, seule preuve que la nouvelle page est chargée et connectée.
Vérifier Que L'utilisateur Est Connecté
    Wait Until Element Is Not Visible    ${LIEN_SE_CONNECTER}    timeout=10s
    Wait Until Element Is Visible    ${BOUTON_MENU_COMPTE}    timeout=15s

Se connecter
    [Arguments]    ${identifiant}    ${mot_de_passe}
    Accéder A La Page De Connexion
    Saisir Le Nom d'Utilisateur    ${identifiant}
    Saisir Le Mot De Passe    ${mot_de_passe}
    Soumettre Le Formulaire De Connexion
    Vérifier Que L'utilisateur Est Connecté

Se Connecter En Tant Que Voyageur
    Se connecter    ${VOYAGEUR_EMAIL}    ${VOYAGEUR_MDP}

Se Connecter En Tant Que Hote Dénia
    Se connecter    ${HOTE_EMAIL_DENIA}    ${HOTE_MDP_DENIA}

Se Connecter En Tant Que Hote Xabia
    Se connecter    ${HOTE_EMAIL_XABIA}    ${HOTE_MDP_XABIA}

Se Connecter En Tant Que Hote Saint Malo
    Se connecter    ${HOTE_EMAIL_SAINTMALO}    ${HOTE_MDP_SAINTMALO}

# Déconnecte l'utilisateur "Voyageur" via le menu compte et revient à l'accueil déconnecté
Réinitialiser Session Voyageurs
    Click Element    ${BOUTON_MENU_COMPTE}
    Wait Until Element Is Visible    ${LIEN_SE_DECONNECTER_VOYAGEURS}    timeout=10s
    Click Element    ${LIEN_SE_DECONNECTER_VOYAGEURS}
    Wait Until Element Is Visible    ${LIEN_SE_CONNECTER}    timeout=10s

# Déconnecte l'utilisateur "Hôte" via le menu compte et revient à l'accueil déconnecté
Réinitialiser Session Hôte
    Click Element    ${BOUTON_MENU_COMPTE}
    Wait Until Element Is Visible    ${LIEN_SE_DECONNECTER_HOTE}    timeout=10s
    Click Element    ${LIEN_SE_DECONNECTER_HOTE}
    Wait Until Element Is Visible    ${LIEN_SE_CONNECTER}    timeout=10s
    