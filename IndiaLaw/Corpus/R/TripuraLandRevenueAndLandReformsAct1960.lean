import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.TripuraLandRevenueAndLandReformsAct1960

namespace IndiaLaw.Corpus.R.TripuraLandRevenueAndLandReformsAct1960
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.TripuraLandRevenueAndLandReformsAct1960.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "144", "(2)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "144", "(1)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "186", "(1)(b)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "118", "(1)(c)"⟩, "clauses (c) and (d)"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "186", "(1)(b)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "118", "(1)(d)"⟩, "clauses (c) and (d)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "9", "(1)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "15", ""⟩, "section 15"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "33", "(2)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "34", ""⟩, "section 34"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "36", ""⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "34", ""⟩, "section 34"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "37", "(1)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "34", ""⟩, "section 34"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "37", "(3)(c)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "41", ""⟩, "section 41"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "44", "(6)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "46", ""⟩, "section 46"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "44", "(6)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "27", ""⟩, "section 27"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "69", "(1)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "71", ""⟩, "section 71"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "69", "(2)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "71", ""⟩, "section 71"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "74", ""⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "73", ""⟩, "section 73"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "74", "(1)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "71", ""⟩, "section 71"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "74", "(1)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "73", ""⟩, "clause (b) of section 73"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "74", "(2)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "73", ""⟩, "clause (b) of section 73"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "84", "(2)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "85", ""⟩, "section 85"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "93", "(2)(c)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "93", "(1)(e)"⟩, "clause (e) of sub-section (1)"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "95", "(2)(ee)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "79", ""⟩, "section 79"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "100", "(1)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "101", ""⟩, "section 101"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "100", "(3)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "102", ""⟩, "sub-section (2) of section 102"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "118", "(1)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "101", ""⟩, "section 101"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "118", "(1)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "103", ""⟩, "section 103"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "118", "(3)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "101", ""⟩, "sub-section (3) of section 101"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "120", "(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "103", ""⟩, "section 103"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "120", "(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "101", ""⟩, "section 101"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "120", "(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "119", ""⟩, "section 119"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "120", "(3)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "109", ""⟩, "section 109"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "136", "(1)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "135", ""⟩, "sections 134 and 135"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "136", "(1)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "135", ""⟩, "section 135"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "137", "(1)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "135", ""⟩, "section 135"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "154", "(1)(b)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "135", ""⟩, "section 135"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "161", "(2)(o)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "145", ""⟩, "section 145"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "161", "(2)(q)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "155", ""⟩, "sections 155 and 157"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "165", "(1)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "166", ""⟩, "section 166"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "165", "(1)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "168", ""⟩, "section 168 and section 169"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "165", "(1)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "167", ""⟩, "section 167"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "165", "(2)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "167", ""⟩, "section 167"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "170", "(1)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "167", ""⟩, "sub-section (3) of section 167"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "171", "(4)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "168", ""⟩, "sub-section (4) of section 168"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "173", ""⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "167", ""⟩, "sections 167 to 172"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "173", ""⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "168", ""⟩, "sections 167 to 172"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "184", "(2)(b)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "166", ""⟩, "section 166"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "184", "(2)(d)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "167", ""⟩, "sub-section (1) of section 167"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "184", "(2)(e)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "167", ""⟩, "sub-section (3) of section 167"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "186", "(1)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "113", ""⟩, "sections 111 to 117"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "186", "(1)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "114", ""⟩, "sections 111 to 117"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "186", "(1)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "116", ""⟩, "sections 111 to 117"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "186", "(1)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "117", ""⟩, "sections 111 to 117"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "186", "(1)(a)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "133", ""⟩, "clause (d) of section 133"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "186", "(1)(b)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "125", ""⟩, "sub-section (3) of section 125"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "186", "(1)(b)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "186", "(c)"⟩, "clauses (c) and (d)"⟩,
  ⟨⟨"tripura-land-revenue-and-land-reforms-act-1960", "186", "(1)(b)"⟩, ⟨"tripura-land-revenue-and-land-reforms-act-1960", "186", "(d)"⟩, "clauses (c) and (d)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 47 := by decide +kernel

end IndiaLaw.Corpus.R.TripuraLandRevenueAndLandReformsAct1960
