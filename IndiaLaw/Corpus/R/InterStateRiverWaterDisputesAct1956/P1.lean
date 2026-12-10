import IndiaLaw.Corpus.R.InterStateRiverWaterDisputesAct1956

namespace IndiaLaw.Corpus.R.InterStateRiverWaterDisputesAct1956
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"inter-state-river-water-disputes-act-1956", "2", "(b)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "4", ""⟩, "section 4"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "2", "(c)(i)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "7", ""⟩, "section 7"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "4", "(1)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "3", ""⟩, "section 3"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "5", "(1)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "4", ""⟩, "section 4"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "5", "(1)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "8", ""⟩, "section 8"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "5A", ""⟩, ⟨"inter-state-river-water-disputes-act-1956", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "6", "(2)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "6A", "(1)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "6", ""⟩, "section 6"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "6A", "(2)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "6A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "6A", "(3)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "6A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "6A", "(5)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "6A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "7", "(2)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "8", ""⟩, ⟨"inter-state-river-water-disputes-act-1956", "3", ""⟩, "section 3 or section 5"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "8", ""⟩, ⟨"inter-state-river-water-disputes-act-1956", "5", ""⟩, "section 3 or section 5"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "14", "(2)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "14", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "14", "(2)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "4", "(2)"⟩, "sub-sections (2) and (3) of section 4"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "14", "(2)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "4", "(3)"⟩, "sub-sections (2) and (3) of section 4"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "14", "(2)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "5", "(2)"⟩, "sub-sections (2), (3) and (4) of section 5"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "14", "(2)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "5", "(3)"⟩, "sub-sections (2), (3) and (4) of section 5"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "14", "(2)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "5", "(4)"⟩, "sub-sections (2), (3) and (4) of section 5"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "14", "(2)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "5A", ""⟩, "sections 5A to 13"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "14", "(2)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "13", ""⟩, "sections 5A to 13"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "14", "(2)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "14", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"inter-state-river-water-disputes-act-1956", "14", "(3)"⟩, ⟨"inter-state-river-water-disputes-act-1956", "14", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.InterStateRiverWaterDisputesAct1956
