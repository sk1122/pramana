import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963
import IndiaLaw.Corpus.A.PunjabReorganisationAct1966
import IndiaLaw.Corpus.A.UnionTerritoriesSeparationOfJudicialAndExecutiveFunctionsAct1969

namespace IndiaLaw.Corpus.R.UnionTerritoriesSeparationOfJudicialAndExecutiveFunctionsAct1969
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963.index, IndiaLaw.Corpus.A.PunjabReorganisationAct1966.index, IndiaLaw.Corpus.A.UnionTerritoriesSeparationOfJudicialAndExecutiveFunctionsAct1969.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "9", ""⟩, ⟨"government-of-union-territories-act-1963", "21", ""⟩, "section 21 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "9", "(2B)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "9", "(2A)"⟩, "sub-section (2A)"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "9", "(1)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "16", ""⟩, "section 16"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "10", "(1)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "12", ""⟩, "sub-sections (2) and (3) of section 12"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "10", "(1)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "15", ""⟩, "section 15"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "17A", "(1)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "12", ""⟩, "sub-section (1) of section 12"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "17A", "(1)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "13", ""⟩, "section 13 and section 14"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "17A", "(1)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "14", ""⟩, "section 13 and section 14"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "19", ""⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "28", ""⟩, "section 28 or section 29"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "19", ""⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "29", ""⟩, "section 28 or section 29"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "19", "(b)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "19", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "62", "(i)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "62", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "74", "(i)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "74", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "83", "(i)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "83", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "89", ""⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "36", ""⟩, "section 36"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "89", "(3)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "84", ""⟩, "sections 83, 84 and 86"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "89", "(2)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "78", ""⟩, "section 78"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "89", "(2)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "29B", ""⟩, "section 29B"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "89", "(15)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "37", ""⟩, "sections 37 and 38"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "89", "(15)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "38", ""⟩, "sections 37 and 38"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "89", "(15)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "29B", ""⟩, "section 29B"⟩,
  ⟨⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "89", "(7)"⟩, ⟨"union-territories-separation-of-judicial-and-executive-functions-act-1969", "29B", ""⟩, "section 29B"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 17 := by decide +kernel

end IndiaLaw.Corpus.R.UnionTerritoriesSeparationOfJudicialAndExecutiveFunctionsAct1969
