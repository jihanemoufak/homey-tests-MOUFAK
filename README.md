# homey-tests-MOUFAK

Automatisation des tests de l'application Homey avec Robot Framework
(Projet de fin de bloc B).

## User Story couverte : US07 – Faire une demande de réservation

Fichier : `tests/US07.robot`

- US07-1 : Envoyer une demande sur des dates libres pour 3 nuits, 2 adultes et avec un message
- US07-2 : Envoyer une demande avec un message de 1 caractère
- US07-3 : Envoyer une demande avec un message de 1000 caractères

## Prérequis

- Python 3.8 ou supérieur
- Firefox (le pilote geckodriver est téléchargé automatiquement par Selenium Manager)
- Accès à l'application : http://livraison3.testacademy.fr/

## Installation

```
git clone https://github.com/jihanemoufak/homey-tests-MOUFAK.git
cd homey-tests-MOUFAK
pip install -r requirements.txt
```

## Organisation (Page Object Model)

```
tests/
└── US07.robot                 # cas de test de l'US07
resources/
├── commun.resource            # mots-clés partagés : navigateur, nettoyage des demandes, calcul de dates
├── connexion.resource         # connexion aux comptes voyageur et hôtes
├── logement.resource          # page d'une annonce : dates, voyageurs, message, envoi de la demande
├── espace_voyageur.resource   # tableau de bord voyageur : statut, détail, annulation d'une demande
├── espace_hote.resource       # tableau de bord hôte : demandes reçues, statut, message
└── variables.resource         # URL, navigateur, comptes, annonces et données de test
```

## Lancer les tests

```
robot --outputdir results tests
```

Les résultats (`report.html`, `log.html`) sont générés dans `results/`, qui est
ignoré par Git.

Les mots de passe des comptes de test ne sont pas dans le dépôt : ils sont
fournis à l'exécution, soit par le paramètre utilisateur VS Code
`robotcode.robot.variables`, soit en ligne de commande :

```
robot --outputdir results --variable VOYAGEUR_MDP:<mot de passe> --variable HOTE_MDP_DENIA:<mot de passe> tests
```

Variables attendues : `VOYAGEUR_MDP`, `HOTE_MDP_DENIA`, `HOTE_MDP_XABIA`,
`HOTE_MDP_SAINTMALO`.

## Anomalie connue

En mode desktop, le champ message (`guest_message`) est absent du formulaire de
réservation. Les tests concernés portent le tag `anomalie` et peuvent être
exécutés sans les compter en échec :

```
robot --outputdir results --skiponfailure anomalie tests
```
