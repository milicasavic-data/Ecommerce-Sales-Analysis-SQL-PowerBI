SELECT 
Proizvodi.kategorija,
Sum(Porudzbine.komada * Proizvodi.prodajna_cena) as uk_prihod,
Sum(Porudzbine.komada * (Proizvodi.prodajna_cena - Proizvodi.nabavna_cena) as uk_cist_prihod
From Proizvodi
    Inner join Porudzbine
    on Proizvodi.proizvod_id = Porudzbine.proizvod_id
where Porudzbine.status_porudzbine = 'Isporuceno'
Group by Proizvodi.kategorija
order by uk_cist_prihod desc;

SELECT
kanal_prodaje,
count (porudzbina_id) as uk_broj_porudzbina,
Sum (case when status_porudzbine = 'Vraceno' then 1 else 0 end) as br_vracenih_porudzbina
from Porudzbine
group by kanal_prodaje
order by  br_vracenih_porudzbina desc;

SELECT 
    kupci.ime_prezime, 
    kupci.grad,
    SUM(porudzbine.komada * proizvodi.prodajna_cena) AS uk_prihod,
    RANK() OVER (ORDER BY SUM(porudzbine.komada * proizvodi.prodajna_cena) DESC) AS rang
FROM kupci 
INNER JOIN porudzbine ON kupci.kupac_id = porudzbine.kupac_id
INNER JOIN proizvodi ON porudzbine.proizvod_id = proizvodi.proizvod_id
WHERE kupci.tip_kupca = 'VIP' 
  AND porudzbine.status_porudzbine = 'Isporuceno'
GROUP BY kupci.ime_prezime, kupci.grad
ORDER BY rang ASC;