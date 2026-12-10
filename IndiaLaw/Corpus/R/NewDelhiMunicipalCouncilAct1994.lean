import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957
import IndiaLaw.Corpus.A.NewDelhiMunicipalCouncilAct1994

namespace IndiaLaw.Corpus.R.NewDelhiMunicipalCouncilAct1994
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.DelhiMunicipalCorporationAct1957.index, IndiaLaw.Corpus.A.NewDelhiMunicipalCouncilAct1994.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"new-delhi-municipal-council-act-1994", "147", "(2)"⟩, ⟨"new-delhi-municipal-council-act-1994", "147", "(1)(c)"⟩, "clause (c) thereof"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "398", "(1)(a)"⟩, ⟨"new-delhi-municipal-council-act-1994", "398", "(2)(b)"⟩, "clauses (a) and (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"new-delhi-municipal-council-act-1994", "4", "(3)(b)"⟩, ⟨"new-delhi-municipal-council-act-1994", "4", "(1)(d)"⟩, "clause (d) of sub-section (1)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "4", "(4)"⟩, ⟨"new-delhi-municipal-council-act-1994", "4", "(1)(d)"⟩, "clauses (b) and (d) of sub-section (1)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "49", ""⟩, ⟨"new-delhi-municipal-council-act-1994", "49", "(c)"⟩, "clauses (c), (e) or (f)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "49", ""⟩, ⟨"new-delhi-municipal-council-act-1994", "49", "(e)"⟩, "clauses (c), (e) or (f)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "49", ""⟩, ⟨"new-delhi-municipal-council-act-1994", "49", "(f)"⟩, "clauses (c), (e) or (f)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "64C", "(1)"⟩, ⟨"new-delhi-municipal-council-act-1994", "64B", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 64B"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "64D", "(1)"⟩, ⟨"new-delhi-municipal-council-act-1994", "64B", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 64B"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "64D", "(3)"⟩, ⟨"new-delhi-municipal-council-act-1994", "64B", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 64B"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "64F", "(1)"⟩, ⟨"new-delhi-municipal-council-act-1994", "64B", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 64B"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "64F", "(3)"⟩, ⟨"new-delhi-municipal-council-act-1994", "64B", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 64B"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "107", "(2)"⟩, ⟨"new-delhi-municipal-council-act-1994", "107", "(6)"⟩, "sub-sections (6) and (7)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "107", "(2)"⟩, ⟨"new-delhi-municipal-council-act-1994", "107", "(7)"⟩, "sub-sections (6) and (7)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "194", "(2)"⟩, ⟨"new-delhi-municipal-council-act-1994", "194", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "207", "(1)(b)"⟩, ⟨"new-delhi-municipal-council-act-1994", "207", "(c)"⟩, "clauses (a) and (c)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "224", "(2)"⟩, ⟨"new-delhi-municipal-council-act-1994", "229", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 229"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "229", "(2)"⟩, ⟨"new-delhi-municipal-council-act-1994", "229", "(1)(b)"⟩, "clause (b) or clause (c) of sub-section (1)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "229", "(2)"⟩, ⟨"new-delhi-municipal-council-act-1994", "229", "(1)(c)"⟩, "clause (b) or clause (c) of sub-section (1)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "229", "(3)"⟩, ⟨"new-delhi-municipal-council-act-1994", "229", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "229", "(3)"⟩, ⟨"new-delhi-municipal-council-act-1994", "229", "(1)(c)"⟩, "clause (b) or clause (c) of sub-section (1)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "325", "(4)"⟩, ⟨"new-delhi-municipal-council-act-1994", "325", "(i)"⟩, "clause (i)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "327", "(1)(c)"⟩, ⟨"new-delhi-municipal-council-act-1994", "327", "(d)"⟩, "clause (d)"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "369", "(2)"⟩, ⟨"new-delhi-municipal-council-act-1994", "4", "(1)(d)"⟩, "clauses (b) and (d) of sub-section (1) of section 4"⟩,
  ⟨⟨"new-delhi-municipal-council-act-1994", "373", "(c)"⟩, ⟨"new-delhi-municipal-council-act-1994", "373", "(b)"⟩, "clauses (a) and (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NewDelhiMunicipalCouncilAct1994
