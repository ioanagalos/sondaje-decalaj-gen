# Percepția tinerilor asupra decalajului de gen în salarii și pensii în România

Proiect la disciplina Sondaje și Anchete Statistice, Facultatea de Cibernetică, Statistică și Informatică Economică, ASE București. Analiza e făcută în JASP și R, pe un chestionar online completat de 128 de tineri de 18-30 de ani, iar estimările lor sunt comparate cu datele oficiale Eurostat.

Documentul complet, cu proiectarea sondajului, analiza și bibliografia, este în [Proiect_Sondaje_Galos_Ioana.pdf](Proiect_Sondaje_Galos_Ioana.pdf).

## Întrebarea de la care am pornit

Cât de aproape de realitate sunt estimările tinerilor despre decalajul salarial, decalajul la pensii și ponderea femeilor în funcții de conducere, și ce știu despre legislație?

## Rezultate principale

| Întrebare | Estimarea tinerilor | Valoarea reală (Eurostat) | Verdict |
| --- | --- | --- | --- |
| Salariul femeii la 100 ai bărbatului | 86,70 | 96,3 (2024) | supraestimat (p < ,001) |
| Pensia femeii la 100 ai bărbatului | 81,33 | 78,9 (2025) | estimat corect (p = ,145) |
| Femei în conducere la 100 de manageri | 29,47 | 32,4 (2025) | ușor subestimat (p = ,041) |

Tinerii văd un decalaj salarial de 13,3%, față de 3,7% în statistici. Decalajul la pensii îl estimează aproape corect: 18,7%, față de 21,1%. Cunoștințele despre lege sunt slabe, iar doar 23,4% știu că legea română interzice plata diferită pentru aceeași muncă. Cel mai puternic factor asociat cu importanța acordată problemei este să cunoști personal un caz de discriminare: 8,87 puncte din 10, față de 6,67 la cei care nu cunosc pe nimeni (ANOVA, p < ,001). Regresia liniară explică 32,6% din variația notei de importanță.

## Metode

Statistici descriptive cu intervale de încredere (Clopper-Pearson pentru proporții), teste t și Wilcoxon, comparații între femei și bărbați (Welch și Mann-Whitney), testul t pentru eșantioane perechi, ANOVA cu Welch și Games-Howell, corelații Pearson și Spearman, teste χ² de independență și regresie liniară multiplă.

## Conținutul repository-ului

- `scripturi`: scriptul R care descarcă din Eurostat indicatorii de referință.
- `date_referinta`: valorile de referință salvate din Eurostat.
- `rezultate_jasp`: rezultatele complete din JASP, în format HTML.
- `grafice`: graficul comparativ România și UE.

Răspunsurile din chestionar nu sunt incluse, pentru că sunt date personale.

## Limite

Eșantionul este neprobabilist, vine aproape numai din mediul urban (București și Cluj) și are 128 de răspunsuri, așa că rezultatele descriu eșantionul și nu se extind statistic la toți tinerii din România.

## Surse

Eurostat (sdg_05_20, earn_gr_gpgr2ag, ilc_pnp13, lfsa_egais, demo_pjan), EIGE, OECD și legislația română și europeană, listate complet în bibliografia documentului.

Galoș Ioana, CSIE, ASE București
