import IndiaLaw.Corpus.R.IndianTollsArmyAndAirForceAct1901

namespace IndiaLaw.Corpus.R.IndianTollsArmyAndAirForceAct1901
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indian-tolls-army-and-air-force-act-1901", "2", "(d)"⟩, ⟨"army-act-1950", "3", "(f)(xxi)"⟩, "clause (xxi) of section 3 of the Army Act, 1950"⟩,
  ⟨⟨"indian-tolls-army-and-air-force-act-1901", "2", "(d)"⟩, ⟨"air-force-act-1950", "4", "(iv)"⟩, "clause (iv) of section 4 of the Air Force Act, 1950"⟩,
  ⟨⟨"indian-tolls-army-and-air-force-act-1901", "5", ""⟩, ⟨"indian-tolls-army-and-air-force-act-1901", "3", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"indian-tolls-army-and-air-force-act-1901", "5", ""⟩, ⟨"indian-tolls-army-and-air-force-act-1901", "4", ""⟩, "section 3 or section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianTollsArmyAndAirForceAct1901
