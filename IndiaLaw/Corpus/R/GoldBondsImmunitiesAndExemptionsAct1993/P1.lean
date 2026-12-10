import IndiaLaw.Corpus.R.GoldBondsImmunitiesAndExemptionsAct1993

namespace IndiaLaw.Corpus.R.GoldBondsImmunitiesAndExemptionsAct1993
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"gold-bonds-immunities-and-exemptions-act-1993", "2", "(a)"⟩, ⟨"gold-bonds-immunities-and-exemptions-act-1993", "3", ""⟩, "section 3"⟩,
  ⟨⟨"gold-bonds-immunities-and-exemptions-act-1993", "3", "(2)"⟩, ⟨"gold-bonds-immunities-and-exemptions-act-1993", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"gold-bonds-immunities-and-exemptions-act-1993", "4", "(2)"⟩, ⟨"gold-bonds-immunities-and-exemptions-act-1993", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"gold-bonds-immunities-and-exemptions-act-1993", "5", ""⟩, ⟨"gold-bonds-immunities-and-exemptions-act-1993", "4", ""⟩, "section 4"⟩,
  ⟨⟨"gold-bonds-immunities-and-exemptions-act-1993", "6", "(2)"⟩, ⟨"gold-bonds-immunities-and-exemptions-act-1993", "4", ""⟩, "Section 4"⟩,
  ⟨⟨"gold-bonds-immunities-and-exemptions-act-1993", "6", "(2)"⟩, ⟨"gold-bonds-immunities-and-exemptions-act-1993", "5", ""⟩, "Section 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.GoldBondsImmunitiesAndExemptionsAct1993
