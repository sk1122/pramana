import IndiaLaw.Corpus.R.LiveStockImportationAct1898

namespace IndiaLaw.Corpus.R.LiveStockImportationAct1898
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"live-stock-importation-act-1898", "3", "(2)"⟩, ⟨"live-stock-importation-act-1898", "3", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"live-stock-importation-act-1898", "3", "(2)"⟩, ⟨"live-stock-importation-act-1898", "3A", ""⟩, "section 3A"⟩,
  ⟨⟨"live-stock-importation-act-1898", "3", "(2)"⟩, ⟨"customs-act-1962", "11", ""⟩, "section 11 of the Customs Act, 1962"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.LiveStockImportationAct1898
