import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963
import IndiaLaw.Corpus.A.ManipurHillAreasDistrictCouncilsAct1971

namespace IndiaLaw.Corpus.R.ManipurHillAreasDistrictCouncilsAct1971
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GovernmentOfUnionTerritoriesAct1963.index, IndiaLaw.Corpus.A.ManipurHillAreasDistrictCouncilsAct1971.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"manipur-hill-areas-district-councils-act-1971", "47", "(1)(a)"⟩, ⟨"manipur-hill-areas-district-councils-act-1971", "47", "(2)(b)"⟩, "clause (a) or clause (b) or clause (c)"⟩,
  ⟨⟨"manipur-hill-areas-district-councils-act-1971", "47", "(1)(a)"⟩, ⟨"manipur-hill-areas-district-councils-act-1971", "47", "(2)(c)"⟩, "clause (a) or clause (b) or clause (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"manipur-hill-areas-district-councils-act-1971", "2", "(f)"⟩, ⟨"government-of-union-territories-act-1963", "52", ""⟩, "sub-section (2) of section 52 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"manipur-hill-areas-district-councils-act-1971", "2", "(g)"⟩, ⟨"government-of-union-territories-act-1963", "52", ""⟩, "section 52 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"manipur-hill-areas-district-councils-act-1971", "29", "(1)(xvi)"⟩, ⟨"government-of-union-territories-act-1963", "52", ""⟩, "section 52 of the Government of Union Territories Act, 1963"⟩,
  ⟨⟨"manipur-hill-areas-district-councils-act-1971", "48", "(ii)"⟩, ⟨"manipur-hill-areas-district-councils-act-1971", "29", "(xvii)"⟩, "clause (xvii) of section 29"⟩,
  ⟨⟨"manipur-hill-areas-district-councils-act-1971", "53", "(2)"⟩, ⟨"government-of-union-territories-act-1963", "52", ""⟩, "section 52 of that Act"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 4 := by decide +kernel

end IndiaLaw.Corpus.R.ManipurHillAreasDistrictCouncilsAct1971
