# Výuková data L12

Soubor `zabky_nadrze.csv` obsahuje 485 mladých žab (žabek) severoamerického druhu *Lithobates blairi*, které v pokusných nádržích dokončily metamorfózu. Jeden řádek představuje jednu žabku. Žabky pocházejí z 16 nádrží o objemu 1 000 l, do každé z nich bylo na začátku pokusu vysazeno 50 pulců. Osm nádrží před pokusem vyschlo a bylo znovu napuštěno, osm nevyschlo. Úprava se tedy týká celých nádrží, nikoli jednotlivých žabek.

| Sloupec | Obsah |
|---|---|
| `nadrz` | označení nádrže: písmeno N a číslo nádrže v původním pokusu (např. `N27`) |
| `vyschnuti` | `vyschla` = nádrž před pokusem vyschla a byla znovu napuštěna; `nevyschla` = nádrž nevyschla |
| `poradi_zabky` | pořadové číslo žabky v rámci nádrže |
| `datum_metamorfozy` | datum, kdy byla žabka po metamorfóze odlovena a změřena |
| `den_pokusu` | počet dní od začátku pokusu (8. 5. 2021) |
| `delka_tela_mm` | délka těla od špičky čenichu ke kloace (mm, celá čísla) |
| `hmotnost_mokra_g` | hmotnost živé žabky (g) |
| `hmotnost_sucha_g` | hmotnost po vysušení (g) |

Data pocházejí z pokusu K. J. Ward, S. E. M. Burkhead, E. A. Stybr-Burrus a T. M. Luhringa provedeného v roce 2021 na terénní stanici Wichita State University v Kansasu (USA). Výsledky vyšly v článku Ward et al. (2023) v časopise *Freshwater Biology*, [doi:10.1111/fwb.14157](https://doi.org/10.1111/fwb.14157). Původní dataset je zveřejněn v repozitáři Dryad, [doi:10.5061/dryad.hx3ffbgkn](https://doi.org/10.5061/dryad.hx3ffbgkn), pod licencí [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/). Používáme z něj soubor `Frog_Metamorph_Data_Dryad.xlsx`. V původním pokusu měly nádrže i další úpravy (s rybami a bez obratlovců); žabky však dokončily metamorfózu jen v nádržích, kde byli pulci bez ryb, a proto tabulka obsahuje jen tyto nádrže.

Reprodukovatelnou přípravu provádí skript `R/prepare_frog_data.R`. Repozitář Dryad nepovoluje stahování skriptem, proto skript stáhne totožný soubor z jeho zrcadla v repozitáři Zenodo ([záznam 8083635](https://zenodo.org/records/8083635)) a ověří jeho otisk SHA-256 (`cc879383de5a35a7ee57c9e6b446bb9c364bc9fd7007452e55ba39ea06f2fef4`). Skript převede kód úpravy na slovní popis vyschnutí, přejmenuje sloupce do češtiny, vynechá pomocné hmotnosti vážicích kelímků a suchou hmotnost (rozdíl dvou vážení s přesností 0,001 g) zaokrouhlí na tři desetinná místa, aby odstranil šum počítačového zaokrouhlování. Řádky nefiltruje a žádné naměřené hodnoty nemění.

SHA-256 souboru `zabky_nadrze.csv`: `f118373203097f1d40062112c5ee9ee0cfd89c79229a7b1e7f78e732d6d0683e`.

Na tato převzatá data se nevztahuje licence původního výukového obsahu v kořenovém `LICENSE.md`; při dalším použití uveďte původní článek a dataset.

## Krabi z lekce L05

Soubor `pie_crab.csv` je nezměněná kopie tabulky jednotlivých krabů z lekce L05 (392 samců kraba *Minuca pugnax* ze 13 slanisek; zeměpisná šířka a šířka krunýře). V této lekci slouží jen k připomenutí, proč jsme v L05 modelovali průměry slanisek. Data pocházejí z výukového vzorku `pie_crab` v balíčku [`lterdatasampler`](https://lter.github.io/lterdatasampler/) (Plum Island Ecosystems LTER; původní dataset [doi:10.6073/pasta/4c27d2e778d3325d3830a5142e3839bb](https://doi.org/10.6073/pasta/4c27d2e778d3325d3830a5142e3839bb), studie [doi:10.1002/ece3.5883](https://doi.org/10.1002/ece3.5883)); licenční záznam balíčku uvádí pro výukové vzorky [CC0](https://creativecommons.org/publicdomain/zero/1.0/). Reprodukovatelnou přípravu obsahuje skript `R/prepare_crab_data.R` v repozitáři L05.

SHA-256 souboru `pie_crab.csv`: `4ea1b496f05c409602b0657ca95505025c254a2f5595bfb7aa5f9fa4f85fb258`.

## Ochmet na dubech z předchozí lekce

Soubor `ochmet_duby.csv` je nezměněná kopie výukové tabulky z lekce o zobecněných lineárních modelech (L11): 1 015 kmenů dubu zimního (*Quercus petraea*) na trvalé ploše Nad Šobesem v Národním parku Podyjí, s průměrem kmene, napadením ochmetem evropským (*Loranthus europaeus*), počtem keřů ochmetu, vzdáleností k nejbližšímu napadenému kmeni a indexem konkurence. V této lekci slouží jen k obrázkům v opakovacím kvízu o předchozí lekci (sloupcový graf počtu keřů, predikované pravděpodobnosti napadení a výstup Poissonova modelu); popis sloupců je v `data/README.md` repozitáře L11.

Údaje pocházejí z článku R. Matula, M. Svátek, M. Pálková, D. Volařík a T. Vrška (2015): Mistletoe infection in an oak forest is influenced by competition and host size. *PLoS ONE* 10(5): e0127055, <https://doi.org/10.1371/journal.pone.0127055>. Data autoři zveřejnili v repozitáři Dryad (<https://doi.org/10.5061/dryad.vk283>) pod licencí [CC0](https://creativecommons.org/publicdomain/zero/1.0/). Reprodukovatelnou přípravu obsahuje skript `R/prepare_mistletoe_data.R` v repozitáři L11.

SHA-256 souboru `ochmet_duby.csv`: `a930455340957c4d91644df3cf0945a2536374518dc958a22e6e69af997dc7f1` (shodný s L11).

Na tato převzatá data se nevztahuje licence původního výukového obsahu v kořenovém `LICENSE.md`. Data jsou volná (CC0); při dalším použití přesto prosím citujte původní článek a datový záznam.
