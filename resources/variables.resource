*** Variables ***
# =============================================================================
# CONFIGURATION GÉNÉRALE
# =============================================================================
${URL}                            http://livraison3.testacademy.fr/
${BROWSER}                        firefox

# =============================================================================
# COMPTES DE TEST VOYAGEUR
# =============================================================================
${VOYAGEUR_EMAIL}    jihane.boucher+voyageur@gmail.com
${VOYAGEUR_MDP}    A_NE_PAS_COMMITTER

# =============================================================================
# DONNÉES DE TEST HOTE DENIA
# =============================================================================
${HOTE_EMAIL_DENIA}    jihane.boucher@gmail.com
${HOTE_MDP_DENIA}    A_NE_PAS_COMMITTER
${URL_LOGEMENT_DENIA}    http://livraison3.testacademy.fr/index.php/listing/villa-evasion-piscine-privee-et-vue-sur-mer/
${PRIX_NUIT_DENIA}            250
${FRAIS_MENAGE_DENIA}         80
${DEPOT_GARANTIE_DENIA}       1000
${TAUX_TAXE_DENIA}            20      

# =============================================================================
# DONNÉES DE TEST HOTE XABIA
# =============================================================================
${HOTE_EMAIL_XABIA}    jihane.boucher+hote-xabia@gmail.com
${HOTE_MDP_XABIA}    A_NE_PAS_COMMITTER
${URL_LOGEMENT_XABIA}    http://livraison3.testacademy.fr/index.php/listing/chambre-privee-lumineuse-avec-terrasse/
${PRIX_NUIT_XABIA}            80
${FRAIS_MENAGE_XABIA}         40
${DEPOT_GARANTIE_XABIA}       200
${TAUX_TAXE_XABIA}            20      # en %, appliqué aux nuits + frais de ménage

# =============================================================================
# DONNÉES DE TEST HOTE SAINT MALO
# =============================================================================
${HOTE_EMAIL_SAINTMALO}    jihane.boucher+hote-saintmalo@gmail.com
${HOTE_MDP_SAINTMALO}    A_NE_PAS_COMMITTER
${URL_LOGEMENT_SAINTMALO}    http://livraison3.testacademy.fr/index.php/listing/chambre-cosy-avec-vue-sur-la-mer-a-saint-malo/
${PRIX_NUIT_SAINTMALO}            100.03
${FRAIS_MENAGE_SAINTMALO}         10
${DEPOT_GARANTIE_SAINTMALO}       20
${TAUX_TAXE_SAINTMALO}            20      # en %, appliqué aux nuits + frais de ménage (confirmé par le PO)



# Dates de test : nombre de jours à partir d'aujourd'hui (RG-04 : début ≥ demain)
# Toutes ≤ J+28 : le calendrier n'affiche que le mois en cours et le suivant.
${JOUR_ARRIVEE_US07_1}            1     # ex. : J+1 → J+4 = 3 nuits
${JOUR_DEPART_US07_1}             4
${JOUR_ARRIVEE_US07_2}            4     # 3 nuits
${JOUR_DEPART_US07_2}             7
${JOUR_ARRIVEE_US07_3}            7     # 3 nuits
${JOUR_DEPART_US07_3}             10
${JOUR_ARRIVEE_US07_4_ATTENTE}    11    # 3 nuits en attente
${JOUR_DEPART_US07_4_ATTENTE}     14
${JOUR_ARRIVEE_US07_4}            10    # englobe les nuits en attente
${JOUR_DEPART_US07_4}             15
${JOUR_ARRIVEE_US07_5_ATTENTE}    16    # 3 nuits en attente
${JOUR_DEPART_US07_5_ATTENTE}     19
${JOUR_ARRIVEE_US07_5}            15    # chevauche seulement la 1re nuit en attente
${JOUR_DEPART_US07_5}             17
${JOUR_ARRIVEE_US07_6_ATTENTE}    19    # 3 nuits en attente
${JOUR_DEPART_US07_6_ATTENTE}     22
${JOUR_ARRIVEE_US07_6}            21    # chevauche seulement la dernière nuit en attente
${JOUR_DEPART_US07_6}             23
${JOUR_ARRIVEE_US07_7_ATTENTE}    23    # 3 nuits en attente
${JOUR_DEPART_US07_7_ATTENTE}     26
${JOUR_ARRIVEE_US07_7}            24    # entièrement comprise dans la demande en attente
${JOUR_DEPART_US07_7}             25
${JOUR_ARRIVEE_US07_8_ATTENTE}   26    # 1 nuit en attente
${JOUR_DEPART_US07_8_ATTENTE}    27
${JOUR_ARRIVEE_US07_8}           26    # exactement les mêmes dates
${JOUR_DEPART_US07_8}            27
# Plus de place sous J+28 : US07-9 réutilise le début de la plage (les tests précédents ont annulé leurs demandes)
${JOUR_ARRIVEE_US07_9_ATTENTE}   3     # 2 nuits en attente
${JOUR_DEPART_US07_9_ATTENTE}    5
${JOUR_ARRIVEE_US07_9}           1     # départ = jour d'arrivée de la demande en attente
${JOUR_DEPART_US07_9}            3
# Arrivée le jour d'un départ (Sc.9) 
${JOUR_ARRIVEE_US07_10_ATTENTE}   6     # 2 nuits en attente
${JOUR_DEPART_US07_10_ATTENTE}    8
${JOUR_ARRIVEE_US07_10}           8     # arrivée = jour de départ de la demande en attente
${JOUR_DEPART_US07_10}            10
# Prix (Sc.13) : annonces dédiées (Xabia, Saint Malo), donc pas de conflit avec les dates de Denia
${JOUR_ARRIVEE_US07_11}           1     # 2 nuits
${JOUR_DEPART_US07_11}            3
${JOUR_ARRIVEE_US07_12}           4     # 1 nuit
${JOUR_DEPART_US07_12}            5
${JOUR_ARRIVEE_US07_13}           1     # 1 nuit
${JOUR_DEPART_US07_13}            2
# Propore annonce (Sc.13)
${JOUR_ARRIVEE_US07_14}           1
${JOUR_DEPART_US07_14}            3
${JOUR_ARRIVEE_PASSEE}           -5
${JOUR_ARRIVEE_VEILLE}           -1
${JOUR_ARRIVEE_AUJOURDHUI}        0
${JOUR_ARRIVEE_DEMAIN}            1
${JOUR_DEPART_DEMAIN}            3
${JOUR_ARRIVEE_US07_20}           5
${JOUR_DEPART_US07_20}            2
${JOUR_ARRIVEE_US07_21}           5
${JOUR_DEPART_US07_21}            4
${JOUR_ARRIVEE_US07_22}           2
${JOUR_DEPART_US07_22}            2
${JOUR_ARRIVEE_US07_27}           4     # 3 nuits
${JOUR_DEPART_US07_27}            7
${JOUR_ARRIVEE_US07_29}           4 
${JOUR_DEPART_US07_29}            4
${JOUR_ARRIVEE_US07_30}           4     # 3 nuits
${JOUR_DEPART_US07_30}            7
${JOUR_ARRIVEE_US07_31}           4
${JOUR_DEPART_US07_31}            7
${JOUR_ARRIVEE_US07_32}           4
${JOUR_DEPART_US07_32}            7
${JOUR_ARRIVEE_US07_33}           4
${JOUR_DEPART_US07_33}            7
${JOUR_ARRIVEE_US07_34}           4
${JOUR_DEPART_US07_34}            7
# Montants attendus du détail du prix (Sc.13), au format affiché par Homey
# US07-11 : Xabia, 2 nuits
${US07_11_NUITS}        160.00€
${US07_11_NETTOYAGE}    40.00€
${US07_11_DEPOT}        200.00€
${US07_11_IMPOTS}       40.00€
${US07_11_TOTAL}        440.00€
# US07-12 : Xabia, 1 nuit
${US07_12_NUITS}        80.00€
${US07_12_NETTOYAGE}    40.00€
${US07_12_DEPOT}        200.00€
${US07_12_IMPOTS}       24.00€
${US07_12_TOTAL}        344.00€
# US07-13 : Saint Malo, 1 nuit, avec arrondi
${US07_13_NUITS}        100.03€
${US07_13_NETTOYAGE}    10.00€
${US07_13_DEPOT}        20.00€
${US07_13_IMPOTS}       22.01€
${US07_13_TOTAL}        152.04€

# Messages
${MESSAGE_VOYAGEURS}          Bonjour, nous arriverons vers 18h.
${MESSAGE_1_CARACTERE}          Z
${MESSAGE_1000_CARACTERE}          ${{ 'Z' * 1000 }}
${NB_NUITS}    3

# Confirmation et non confirmation de réservation
${TEXTE_CONFIRMATION}    Demande de réservation envoyée. Veuillez attendre la confirmation!
${TEXTE_DISPONIBILITE}      Vos dates sont disponibles!
${TEXTE_INDISPONIBILITE}    Vos dates ne sont pas disponibles
${TEXTE_DATES_SUPERIEURE}    La date de départ doit être supérieure à la date d'arrivée
${TEXTE_IMPOSSIBILITE}    Vous ne pouvez pas réserver votre propre annonce.
${TEXTE_NON_CONNECTE}    Vous devez vous connecter pour effectuer une réservation
${TEXTE_DATES_MANQUANTES}    Veuillez choisir les dates
${TEXTE_ADULTES_REQUIS}    Au moins un adulte est requis
${TEXTE_VOYAGEURS_REQUIS}    Veuillez choisir des voyageurs

# Annulation d'une demande de réservation
${MOTIF_ANNULATION}    Je souhaite annuler ma dernière demande
${TEXTE_ANNULATION}    Vous avez annulé la réservation


