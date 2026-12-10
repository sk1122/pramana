import IndiaLaw.Corpus.R.SugarExportPromotionAct1958

namespace IndiaLaw.Corpus.R.SugarExportPromotionAct1958
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"sugar-export-promotion-act-1958", "2", "(b)"⟩, ⟨"sugar-export-promotion-act-1958", "3", ""⟩, "section 3"⟩,
  ⟨⟨"sugar-export-promotion-act-1958", "2", "(c)"⟩, ⟨"sugar-export-promotion-act-1958", "5", ""⟩, "section 5"⟩,
  ⟨⟨"sugar-export-promotion-act-1958", "4", "(2)"⟩, ⟨"sugar-export-promotion-act-1958", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"sugar-export-promotion-act-1958", "5", ""⟩, ⟨"sugar-export-promotion-act-1958", "4", ""⟩, "section 4"⟩,
  ⟨⟨"sugar-export-promotion-act-1958", "5", ""⟩, ⟨"sugar-export-promotion-act-1958", "4", "(2)"⟩, "sub-section (2) of section 4"⟩,
  ⟨⟨"sugar-export-promotion-act-1958", "6", "(2)"⟩, ⟨"sugar-export-promotion-act-1958", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"sugar-export-promotion-act-1958", "6", "(2)"⟩, ⟨"sugar-export-promotion-act-1958", "9", ""⟩, "section 9"⟩,
  ⟨⟨"sugar-export-promotion-act-1958", "7", "(2)"⟩, ⟨"sugar-export-promotion-act-1958", "7", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"sugar-export-promotion-act-1958", "7", "(3)"⟩, ⟨"sugar-export-promotion-act-1958", "7", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"sugar-export-promotion-act-1958", "8", "(2)"⟩, ⟨"sugar-export-promotion-act-1958", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"sugar-export-promotion-act-1958", "9", "(2)"⟩, ⟨"sugar-export-promotion-act-1958", "4", ""⟩, "section 4"⟩,
  ⟨⟨"sugar-export-promotion-act-1958", "10", ""⟩, ⟨"sugar-export-promotion-act-1958", "3", ""⟩, "section 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SugarExportPromotionAct1958
