# Mécanique céleste

On commence au sol de la Lune, on prend du recul jusqu'au système solaire, puis on sort de la Voie lactée pour voir le Soleil faire son tour de galaxie. Tout ça dans un navigateur, sans installation, dans un seul fichier HTML.

![Démo : le faux « vortex » viral comparé à la vraie hélice, puis Saturne en gros plan](docs/demo.gif)

**[Ouvrir la démo](https://AUDA44.github.io/mecanique-celeste/)**

*English: a single-file WebGL planetarium (Three.js). It goes from the surface of the Moon to the whole Milky Way, with Kepler orbits, real Earth and Moon textures, shareable links, 4K export, and a side-by-side debunk of the viral "solar system vortex" video.*

## Ce qu'on peut faire

- **Suivre le ciel en direct.** Le bouton « Direct » passe en temps réel : planètes à leur vraie place, jour et nuit sur la Terre à l'heure exacte, vraie phase de la Lune, lunes de Jupiter au bon endroit.
- **Voir chaque astre avancer.** En touchant une planète ou une lune, une traînée lumineuse dessine le chemin qu'elle vient de parcourir, et son orbite s'allume. Le bouton « Orbite / Rotation » de sa fiche règle la vitesse : un tour d'orbite en 30 secondes, ou 2 h par seconde pour la voir tourner sur elle-même.
- **Zoomer sans limite.** Les surfaces sont calculées au pixel par des shaders. On descend jusqu'au relief de la Lune ou de Mars sans voir de pixel.
- **Voir les vraies planètes.** Mercure, Vénus, Mars, Jupiter, Saturne et ses anneaux, Uranus et Neptune portent leurs cartes réelles. Le relief de Mars et de Mercure prend la lumière rasante, et en s'approchant de Vénus les nuages s'effacent pour montrer la surface radar.
- **Voir la vraie Terre.** Cartes satellite en 8K : océans avec reflet du Soleil, nuages et leur ombre, villes éclairées la nuit, lueur orangée au crépuscule.
- **Partager un instant précis.** Le bouton « Partager » copie un lien qui rouvre la même vue, à la même date, sous le même angle. Avec le champ date, on peut montrer où était la Terre le jour de sa naissance.
- **Lire chaque astre d'un coup d'œil.** L'astre suivi est entouré d'un cercle, et un trait le relie à son nom en capitales, suivi d'une phrase qui le résume (« Jupiter · 1 300 Terres tiendraient dedans »). L'étiquette apparaît aussi sur les photos et les vidéos.
- **Suivre la visite guidée.** Le bouton « Visite guidée » enchaîne en 70 secondes la Terre, la Lune, Jupiter, Saturne, puis la Voie lactée, son bulbe et le Soleil en route autour de la galaxie, avant de reculer jusqu'à Andromède et de jouer la collision en accéléré. La caméra tourne doucement à chaque arrêt, avec un fondu au noir entre les vues. Un geste sur l'écran, ou la touche Échap, l'arrête.
- **Exporter.** Une photo 3840×2160 signée, ou un clip vidéo de 10 secondes, en un clic. « Filmer la visite » enregistre la visite guidée entière. Les vidéos sont calculées image par image à 60 images par seconde puis encodées en MP4 : elles restent parfaitement fluides même sur un ordinateur modeste, qui met simplement plus de temps à les produire. Laissez l'onglet au premier plan pendant le rendu. Sur un navigateur trop ancien pour cette méthode, l'appli filme en temps réel.
- **Tourner en vertical.** Le bouton « Format vertical 9:16 » recadre l'écran comme un reel Instagram ou TikTok : on voit exactement ce qui sera filmé. Les photos sortent alors en 2160×3840 et les vidéos en 1080×1920, avec la signature en haut, hors de la zone que couvrent les boutons des applis.
- **Démonter le « vortex ».** Une vidéo virale montre les planètes traîner derrière le Soleil comme une comète. Le bouton « Comparer au vortex » affiche cette version à côté de la vraie : une hélice, avec des orbites inclinées d'environ 60° sur la trajectoire du Soleil.
- **Le vrai ciel en fond.** Derrière les planètes, le panorama photographique de la Voie lactée par l'ESO, placé à sa vraie position. Par-dessus, 24 723 étoiles réelles du catalogue HYG, chacune avec sa couleur et son éclat. Sirius, Bételgeuse ou Véga sont là où on les voit depuis la Terre.
- **Les constellations.** Un bouton les affiche avec leurs noms en français. En touchant une étoile, on obtient sa fiche : distance en années-lumière, type spectral, température, et depuis combien de temps sa lumière voyage.
- **Plonger dans la galaxie.** La Voie lactée est construite d'après la carte de la NASA et de l'ESO (R. Hurt) : bras, barre, bandes de poussière, bulbe en forme de cacahuète vu par la tranche. On touche « Soleil » et on descend jusqu'aux planètes, qui le suivent en hélice, au milieu des vraies étoiles voisines en 3D.
- **Sortir de la galaxie.** L'onglet « Groupe local » montre nos voisines à leur vraie place et à l'échelle : Andromède à 2,5 millions d'années-lumière, la galaxie du Triangle, les deux Nuages de Magellan, et les halos de matière noire. On avance jusqu'à 10 milliards d'années dans le futur. Le bouton « Scénario » bascule entre deux avenirs. Dans **Collision**, Andromède passe à 20 000 parsecs de la Voie lactée vers 4,9 milliards d'années, repart, revient, et les deux fusionnent en une grande galaxie elliptique vers 7 milliards d'années. Au premier passage, 14 000 étoiles simulées montrent ce que la marée arrache : des anneaux dans Andromède, des bras étirés et des panaches d'étoiles autour de la Voie lactée (bouton « Étoiles »). Dans **Frôlement**, elle passe à environ 570 000 années-lumière et repart. Une étude de 2025 (Sawala et al., *Nature Astronomy*) estime qu'on a à peu près une chance sur deux pour chacun.
- **Plein écran.** Un petit bouton rond, en bas à droite, masque le pupitre (touche `H` au clavier) pour ne garder que le ciel.
- **Monter à bord.** Avec la « Caméra embarquée », on accompagne le Soleil pendant son tour de galaxie : les planètes au premier plan, le cœur de la Voie lactée en fond, et la caméra qui tourne avec la trajectoire.

![Les planètes avec leurs cartes réelles](docs/planetes.png)

![Orion et ses voisines, avec le vrai panorama de la Voie lactée](docs/ciel-orion.png)

| | |
|---|---|
| ![La Terre et ses nuages](docs/terre.png) | ![Saturne et ses anneaux](docs/saturne.png) |
| ![Gros plan sur les cratères de la Lune](docs/lune-gros-plan.png) | ![La Voie lactée vue de haut](docs/voie-lactee.png) |
| ![Les planètes suivent le Soleil dans la galaxie](docs/plongee-galactique.png) | ![Le vortex viral comparé à la vraie hélice](docs/vortex-vs-helice.png) |
| ![La Voie lactée vue par la tranche, bulbe et poussière](docs/voie-lactee-profil.png) | |

## Ce qui est exact, et ce qui ne l'est pas

Pour que tout tienne à l'écran, il a fallu tricher sur certaines échelles. Voici lesquelles.

| Exact | Arrangé pour l'affichage |
|---|---|
| Positions des planètes à la date affichée, avec les éléments orbitaux NASA/JPL valables de 1800 à 2050 | Distances compressées (racine carrée de la distance réelle) |
| Jour et nuit sur la Terre selon l'heure UTC (axe et temps sidéral réels) | Taille des planètes agrandie par rapport aux distances |
| Position et phase de la Lune (précision ≈ 0,3°), lunes de Jupiter (méthode de Meeus) | Titan placé selon sa période, sans éphéméride |
| Tailles des planètes entre elles | Soleil réduit, sinon il avalerait Mercure |
| Périodes de rotation et inclinaison des axes (Vénus à l'envers, Uranus couchée) | Distances des lunes rapprochées |
| Vitesse du Soleil dans la galaxie (≈ 230 km/s, un tour en ≈ 230 millions d'années) | Système solaire agrandi des millions de fois dans la vue galaxie |
| Plan des orbites incliné d'environ 60° sur le plan galactique | Oscillation verticale du Soleil exagérée ×10 |
| Position des étoiles et des constellations (catalogue HYG, écart mesuré ≤ 0,2° depuis Paris) | Étoiles voisines en 3D espacées ×20 autour du système solaire |
| Orientation du plan galactique (matrice officielle équatorial → galactique) | Étoiles de la galaxie tirées de l'illustration de R. Hurt, pas d'un relevé |
| Groupe local : positions, distances et vitesses mesurées d'Andromède, M33 et des Nuages de Magellan ; inclinaison des disques d'Andromède et de M33 | Andromède et M33 dessinées avec l'image de la Voie lactée, teintée et redimensionnée |
| Gravité entre les cinq galaxies et freinage dans les halos de matière noire (friction dynamique de Chandrasekhar), calculés en direct | Les deux scénarios sont des choix, pris dans les marges d'erreur publiées : ce ne sont pas des prédictions |
| Échelle réelle des galaxies et des distances dans le Groupe local | Étoiles-témoins sans gravité propre (méthode de Toomre & Toomre, 1972) : la forme générale des anneaux et des queues est réaliste, pas leur détail |
| Sens de rotation d'Andromède (sa moitié nord-est s'éloigne de nous) et côté proche (nord-ouest) | Galaxies réduites à un cœur dense et un halo : pas de bulbe ni de barre distincts |

**Les deux scénarios du Groupe local.** Tout dépend de la vitesse de côté d'Andromède, mal connue.
- **Collision** prend 34 km/s, le haut de la marge de Hubble (17 ± 17 km/s, van der Marel et al. 2012), ce qui donne un premier passage à environ 20 kpc comme dans les études classiques, avec Andromède à 1,5 × 10¹² masses solaires et le Grand Nuage à 1 × 10¹¹.
- **Frôlement** prend 80 km/s, dans la fourchette de Gaia (57 +35/−31 km/s, van der Marel et al. 2019), avec Andromède à 1 × 10¹² et un Grand Nuage plus lourd, à 1,8 × 10¹¹ (mesures par les courants d'étoiles : 1,4 à 1,9 × 10¹¹).

Données de départ : distance d'Andromède 770 kpc, vitesse d'approche 110 km/s, vitesses 3D d'Andromède et M33 d'après Gaia DR3 (Wu et al. 2025), Nuages de Magellan d'après Kallivayalil et al. 2013, Voie lactée à 1 × 10¹² masses solaires.

Les étoiles du ciel sont réelles. Les 220 000 étoiles de la galaxie vue de loin suivent la carte de R. Hurt, faite d'après les relevés Spitzer et VISTA : la forme est juste, les étoiles prises une à une ne le sont pas.

## Lancer en local

Les textures se chargent par HTTP : un double-clic sur `index.html` ne suffit pas. Le plus simple est d'utiliser le lanceur de votre système, qui démarre un petit serveur et ouvre la page tout seul :

| Système | Lanceur | Remarque |
|---|---|---|
| Windows | `Lancer-Windows.bat` | Utilise Python s'il est installé, sinon un serveur PowerShell intégré à Windows (`outils/serveur.ps1`). |
| macOS | `Lancer-Mac.command` | La première fois, macOS peut le bloquer : clic droit → Ouvrir. Nécessite Python 3. |
| Linux | `lancer-linux.sh` | Nécessite Python 3. |

Gardez la fenêtre du lanceur ouverte pendant l'utilisation : la fermer arrête le serveur. La page s'ouvre sur http://localhost:8000.

En ligne de commande :

```bash
git clone https://github.com/AUDA44/mecanique-celeste.git
cd mecanique-celeste
python3 -m http.server 8000
# puis ouvrir http://localhost:8000
```

`npx serve` fonctionne aussi. Il n'y a ni build ni dépendance à installer : Three.js 0.160 est chargé depuis jsDelivr, une connexion internet est donc nécessaire.

## Publier sur GitHub Pages

Le workflow `.github/workflows/pages.yml` publie le site à chaque push sur `main`. Une seule chose à faire : dans le dépôt, **Settings → Pages → Source : GitHub Actions**.

## Format des liens partagés

L'état tient dans l'ancre de l'adresse, par exemple :

```
#v=sol&t=2001-05-12T12:00&f=terre&s=6&c=3.2,1.1,0.4
```

| Clé | Rôle |
|---|---|
| `v` | vue : `sol`, `hel`, `gal` ou `lg` |
| `t` | date et heure UTC |
| `tg` | temps galactique, en millions d'années (vue `gal`) |
| `lt` | temps dans le futur, en milliards d'années (vue `lg`) |
| `sc` | scénario du Groupe local : `fusion` ou `frole` |
| `f` | astre suivi : `sun`, `terre`, `lune`, `jupiter`… |
| `c` | caméra : distance, angle vertical, angle horizontal |
| `s` | position du curseur de vitesse (0 à 100) |
| `vx` | `1` pour ouvrir la comparaison avec le vortex |
| `live` | `1` pour démarrer en temps réel |
| `ch` | `1` pour démarrer en caméra embarquée (vue `gal`) |
| `cn` | `1` pour afficher les constellations |

## Sous le capot

- Three.js, rendu WebGL avec tampon de profondeur logarithmique : on passe de la surface d'une lune à 80 000 unités de distance sans artefact.
- Contrôles automatiques : la hauteur du Soleil à Paris, les éclipses de 1999 et 2000 et l'exemple de Meeus pour les lunes de Jupiter (16 décembre 1992) sont retrouvés à 0,1° près. La hauteur de Sirius, Bételgeuse et de l'étoile Polaire vue de Paris est retrouvée à 0,2° près.
- Shaders procéduraux (bruit simplex, cellules de Worley pour les cratères) dont le niveau de détail suit le zoom.
- Bloom, tone mapping ACES, résolution qui baisse toute seule si l'appareil peine.
- Textures : Terre en 8K sur ordinateur, autres planètes en 2K au démarrage puis en 4K quand on s'en approche. Si une image ne charge pas, l'astre repasse en rendu procédural.
- Atmosphères avec lueur de crépuscule (orangée sur Terre, bleue sur Mars comme les vrais couchers martiens) et voile épais sur Vénus et Titan.

## Idées pour la suite

- Étoiles-témoins pour M33 et les Nuages de Magellan
- Diffusion atmosphérique physique (ciel bleu, couchers de soleil)
- Éphémérides JPL pour les dates très anciennes
- Version intégrable en une ligne (`<iframe>` ou composant web)

Les contributions sont bienvenues : ouvrez une issue avant un gros changement.

## Licences et crédits

- **Code** : MIT, voir [LICENSE](LICENSE).
- **Textures des planètes et de la Lune** : [Solar System Scope](https://www.solarsystemscope.com/textures/), sous licence [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/), d'après des données de la NASA. Détails dans [tex/CREDITS.md](tex/CREDITS.md).
- **Panorama du ciel** : ESO/S. Brunier, [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
- **Carte de la Voie lactée** : NASA/JPL-Caltech/ESO/R. Hurt (eso1339g), [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
- **Étoiles** : catalogue [HYG](https://github.com/astronexus/HYG-Database), [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/). **Constellations** : [d3-celestial](https://github.com/ofrohn/d3-celestial), BSD 3 clauses. Détails dans [data/CREDITS.md](data/CREDITS.md).
- **Three.js** : licence MIT.
