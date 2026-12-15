# demcp-x-mcp

Serveur MCP de veille X/Twitter pour les tâches planifiées crypto. Autour d'un RSSHub auto-hébergé dans le même conteneur (routes `/twitter`), expose :

- `get_watchlist_tweets(limit_per_account)` : derniers posts des comptes officiels du portefeuille (INJ, AKT, IO, FET, GRT, JASMY, ANKR, ATOM, QNT, RSR, ARB, SYRUP, SOL, MLN, RIO, SNX, BTC, ETH, ASTER).
- `get_user_tweets(handle, limit)` : posts d'un compte précis (handle sans `@`).
- `search_tweets(keyword, limit)` : recherche par mot-clé.
- `get_watchlist()` : liste des comptes suivis.
- `health()` : état du serveur et de RSSHub.

## Déploiement Render (offre gratuite, même patron que les autres demcp-*)

1. Créer un service Web, Docker, région Frankfort, instance gratuite, branch `main`.
2. Variables d'environnement obligatoires (cookies d'un compte X connecté dans un navigateur, onglet Application > Cookies de x.com) :
   - `TWITTER_AUTH_TOKEN` : cookie `auth_token`.
   - `TWITTER_CT0` : cookie `ct0`.
   Ces deux variables sont lues directement par RSSHub. Les refaire si X les invalide (route cassée = premier symptôme).
3. Variable optionnelle : `TRACKED_ACCOUNTS` = liste `handle:label` séparés par des virgules (surcharge la liste par défaut). Certains handles par défaut restent à vérifier (AsterProtocol, quant_ledger, realio_network, maplefinance__) : corriger via cette variable plutôt qu'en commit.
4. Ajouter le connecteur dans Mistral Studio (URL `https://<service>.onrender.com/mcp`), puis tester `health()` puis `get_watchlist_tweets(3)`.

## Limites connues

- Routes Twitter de RSSHub fragiles : dépendent du frontend de X et des cookies ; prévoir des pannes périodiques, la veille retombe sur la recherche web.
- Serveur gratuit Render : mise en veille après ~15 min, réveil ~1 min (règle des deux réessais habituelle).
- RAM partagée RSSHub + MCP sur l'instance gratuite : serré mais prévu sans Chromium (routes sans puppeteer uniquement).
- Aucune écriture, aucune interaction : lecture seule des flux publics, conforme au filtre X strict des prompts (comptes officiels uniquement, aucun claim, aucun giveaway).
