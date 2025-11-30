# azeoo_profile_app

+ Objectif du projet

L’objectif est de développer une application Flutter permettant :

    - D’entrer un userId et de le sauvegarder.

    - De récupérer les données d’un profil utilisateur via une API REST.

    - D’afficher le profil (nom, prénom, avatar) avec gestion : erreurs, chargement, rafraîchissement et cache minimal.

+ Choix techniques

1. State Management : Cubit via flutter_bloc 

Pourquoi ? 
    - Gère efficacement les états (initial, loading, loaded, error). 
    - Testable et simple à maintenir. 
    - Sépare clairement la logique métier (chargement du profil) de l’UI. 

Comment ? 
    - ProfileCubit expose une méthode load(userId) qui émet les états. 
    - ProfileState contient ProfileInitial, ProfileLoading, ProfileLoaded et ProfileError.

2. Architecture modulaire 

Pourquoi ? 
    - Séparation des responsabilités : core pour API, modèles, stockage et repository ; features/profile pour UI et Cubit. 
    - Facilite la maintenance et l’évolutivité (ajout d’autres features). 

Comment ? 
    - Repository encapsule l’accès à l’API et au cache. 
    - Cubit orchestre la récupération et l’état de l’UI. 
    - Views et Widgets gèrent uniquement l’affichage.
3. Navigation : go_router 

Pourquoi ? 
    - Navigation déclarative, scalable et compatible avec des onglets et des shells. 
    - Évite les problèmes de Navigator manuel pour des projets plus complexes.
    
Comment ? 
    - HomeShell contient deux onglets : HomePage et ProfilePage. 
    - GoRouter gère la route initiale "/".

4. Gestion des erreurs 

Pourquoi ? 
    - Les erreurs réseau et API sont fréquentes. 
    - L’UI doit informer l’utilisateur correctement. 

Comment ? 
    - ApiService lève ApiException sur erreur HTTP. 
    - ProfileCubit attrape l’erreur et émet ProfileError. 
    - ProfilePage affiche un message adapté à l’utilisateur. 

5. Cache : SharedPreferences 

Pourquoi ? 
    - Permet un affichage rapide du profil en cas de retour sur l’app. 
    - Simple et suffisant pour ce test. 

Comment ? 
    - Stocke userId et JSON du profil (LocalStorage). 
    - Si erreur réseau, Cubit tente de charger le profil depuis le cache.

6. API Integration 

Pourquoi ? 
Séparer l’UI et la logique réseau permet un code plus propre et testable. 

Comment ? 
    - ApiService encapsule les appels HTTP. 
    - UserRepository transforme la réponse API en UserModel et gère la mise en cache. 
7. Image : cached_network_image 

Pourquoi ? 
    - Evite de recharger l’avatar à chaque affichage. 
    - Gestion automatique du cache image.    

+ Utilisation 

    1. Onglet User identifier : entrer un id → cliquer Sauvegarder → profil affiché automatiquement. 
    2. Onglet Profil : chargement du profil depuis l’API ou cache. 
    3. Cliquer Rafraîchir pour forcer la récupération depuis l’API.