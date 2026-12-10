import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NavyAct1957

namespace IndiaLaw.Corpus.R.NavyAct1957
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NavyAct1957.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"navy-act-1957", "168", "(3)(a)"⟩, ⟨"navy-act-1957", "168", "(5)(b)"⟩, "clause (b) or clause (c)"⟩,
  ⟨⟨"navy-act-1957", "168", "(3)(a)"⟩, ⟨"navy-act-1957", "168", "(5)(c)"⟩, "clause (b) or clause (c)"⟩,
  ⟨⟨"navy-act-1957", "168", "(4)(a)"⟩, ⟨"navy-act-1957", "168", "(5)(b)"⟩, "clause (b) or clause (c)"⟩,
  ⟨⟨"navy-act-1957", "168", "(4)(a)"⟩, ⟨"navy-act-1957", "168", "(5)(c)"⟩, "clause (b) or clause (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"navy-act-1957", "31", "(2)(a)"⟩, ⟨"navy-act-1957", "31", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"navy-act-1957", "31", "(8)"⟩, ⟨"navy-act-1957", "31", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"navy-act-1957", "32", ""⟩, ⟨"navy-act-1957", "28", "(1)"⟩, "sub-sections (1), (2) and (4) of section 28"⟩,
  ⟨⟨"navy-act-1957", "32", ""⟩, ⟨"navy-act-1957", "28", "(2)"⟩, "sub-sections (1), (2) and (4) of section 28"⟩,
  ⟨⟨"navy-act-1957", "32", ""⟩, ⟨"navy-act-1957", "28", "(4)"⟩, "sub-sections (1), (2) and (4) of section 28"⟩,
  ⟨⟨"navy-act-1957", "32", ""⟩, ⟨"navy-act-1957", "29", "(1)"⟩, "sub-sections (1) and (2) of section 29"⟩,
  ⟨⟨"navy-act-1957", "32", ""⟩, ⟨"navy-act-1957", "29", "(2)"⟩, "sub-sections (1) and (2) of section 29"⟩,
  ⟨⟨"navy-act-1957", "176", ""⟩, ⟨"navy-act-1957", "172", "(ii)"⟩, "clause (ii) of section 172"⟩,
  ⟨⟨"navy-act-1957", "177", ""⟩, ⟨"navy-act-1957", "172", "(ii)"⟩, "clause (ii) of section 172"⟩,
  ⟨⟨"navy-act-1957", "179", ""⟩, ⟨"navy-act-1957", "172", "(ii)"⟩, "clause (ii) of section 172"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NavyAct1957
