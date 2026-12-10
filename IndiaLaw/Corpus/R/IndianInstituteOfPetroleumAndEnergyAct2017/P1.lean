import IndiaLaw.Corpus.R.IndianInstituteOfPetroleumAndEnergyAct2017

namespace IndiaLaw.Corpus.R.IndianInstituteOfPetroleumAndEnergyAct2017
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "3", "(a)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "1", "(2)"⟩, "sub-section (2) of section 1"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "3", "(b)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "5", "(1)"⟩, "sub-section (1) of section 5"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "3", "(d)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "20", ""⟩, "section 20"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "3", "(e)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "24", ""⟩, "section 24"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "3", "(f)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "15", "(1)"⟩, "sub-section (1) of section 15"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "3", "(g)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "4", ""⟩, "section 4"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "3", "(h)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "5", "(1)(a)"⟩, "clause (a) of sub-section (1) of section 5"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "3", "(i)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "21", ""⟩, "section 21"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "3", "(j)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "17", ""⟩, "section 17"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "5", "(1)(c)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "25", ""⟩, "section 25"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "6", "(5)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "5", "(1)(f)"⟩, "clause (f) of section 5"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "10", "(2)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "10", "(5)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "4", ""⟩, "section 4"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "25", ""⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "24", ""⟩, "section 24"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "37", "(3)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "37", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "40", "(a)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "40", "(a)"⟩, "clause (a)"⟩,
  ⟨⟨"indian-institute-of-petroleum-and-energy-act-2017", "40", "(a)"⟩, ⟨"indian-institute-of-petroleum-and-energy-act-2017", "25", ""⟩, "section 25"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndianInstituteOfPetroleumAndEnergyAct2017
