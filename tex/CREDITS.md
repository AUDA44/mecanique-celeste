# Crédits des textures

## Planètes et Lune

Les cartes des planètes et de la Lune proviennent de **Solar System Scope**
(https://www.solarsystemscope.com/textures/), qui les a réalisées d'après des données de la NASA.
Elles sont distribuées sous licence **Creative Commons Attribution 4.0 International**
(https://creativecommons.org/licenses/by/4.0/).

Modifications apportées pour ce projet :

- redimensionnement en 8K, 4K et 2K, puis recompression en JPEG pour le web ;
- `earth_specclouds_*.jpg` : le masque des océans (canal rouge) et la carte des nuages (canal vert) sont réunis dans une même image ;
- `moon_*.jpg` : réduction depuis la carte 8K d'origine ;
- planètes : réduction en 4K et 2K ; `saturn_ring_*.png` : bande de 16 ou 8 pixels de haut tirée de la carte des anneaux (couleur et transparence conservées).

| Fichier | Source Solar System Scope |
|---|---|
| `earth_day_8k.jpg`, `earth_day_4k.jpg` | 8k_earth_daymap |
| `earth_night_4k.jpg`, `earth_night_2k.jpg` | 8k_earth_nightmap |
| `earth_normal_4k.jpg`, `earth_normal_2k.jpg` | 8k_earth_normal_map |
| `earth_specclouds_4k.jpg`, `earth_specclouds_2k.jpg` | 8k_earth_specular_map + 8k_earth_clouds |
| `moon_4k.jpg`, `moon_2k.jpg` | 8k_moon |
| `mercury_4k.jpg`, `mercury_2k.jpg` | 8k_mercury |
| `venus_atmosphere_4k.jpg`, `venus_atmosphere_2k.jpg` | 4k_venus_atmosphere |
| `venus_surface_4k.jpg`, `venus_surface_2k.jpg` | 8k_venus_surface |
| `mars_4k.jpg`, `mars_2k.jpg` | 8k_mars |
| `jupiter_4k.jpg`, `jupiter_2k.jpg` | 8k_jupiter |
| `saturn_4k.jpg`, `saturn_2k.jpg` | 8k_saturn |
| `saturn_ring_4k.png`, `saturn_ring_2k.png` | 8k_saturn_ring_alpha |
| `uranus_2k.jpg` | 2k_uranus |
| `neptune_2k.jpg` | 2k_neptune |

## Ciel et Voie lactée

| Fichier | Source | Licence |
|---|---|---|
| `sky_4k.jpg`, `sky_2k.jpg` | Panorama « The Milky Way panorama » (eso0932a), **ESO/S. Brunier**, https://www.eso.org/public/images/eso0932a/ | CC BY 4.0 |
| `galaxy_top_4k.jpg`, `galaxy_top_2k.jpg` | « Artist's impression of the Milky Way » (eso1339g), **NASA/JPL-Caltech/ESO/R. Hurt**, https://www.eso.org/public/images/eso1339g/ | CC BY 4.0 |

Modifications : le panorama est reprojeté en coordonnées galactiques (équirectangulaire, 4096 × 2048 et 2048 × 1024).
L'appli le recale par une petite rotation (3,8°) mesurée sur 62 étoiles brillantes du catalogue HYG.
La carte de la galaxie est réduite en 3840 et 2048 pixels.
L'appli s'en sert comme disque texturé et y prélève ses 220 000 étoiles 3D (positions, couleurs, bandes de poussière).
