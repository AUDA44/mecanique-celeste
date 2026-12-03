# Crédits des données du ciel

## Étoiles : `stars.json`, `stars_names.json`

Tirées du catalogue **HYG** (David Nash, https://github.com/astronexus/HYG-Database),
compilation des catalogues Hipparcos, Yale Bright Star et Gliese.
Licence **Creative Commons Attribution-ShareAlike 4.0** (https://creativecommons.org/licenses/by-sa/4.0/).
Ces deux fichiers restent donc sous CC BY-SA 4.0.

Modifications apportées :

- on garde les 24 723 étoiles visibles à l'œil nu (magnitude 7 ou moins), plus toutes celles situées à moins de 60 parsecs ;
- les positions sont converties en coordonnées écliptiques J2000, puis stockées (4 chiffres significatifs, précision 0,03°) avec la magnitude absolue et l'indice de couleur B−V ;
- les noms propres, les désignations de Bayer, le type spectral et la constellation (en français) sont gardés pour 1 080 étoiles.

## Constellations : `constellations.json`

Tracés et positions des noms tirés de **d3-celestial** (Olaf Frohn, https://github.com/ofrohn/d3-celestial),
licence BSD 3 clauses, reproduite dans `LICENSE-d3-celestial.txt`.
Les tracés sont convertis dans le repère de la simulation et les noms traduits en français.
