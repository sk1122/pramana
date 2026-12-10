import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.WorksOfDefenceAct1903

namespace IndiaLaw.Corpus.R.WorksOfDefenceAct1903
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.WorksOfDefenceAct1903.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"works-of-defence-act-1903", "2", "(h)"⟩, ⟨"works-of-defence-act-1903", "6", "(1)"⟩, "sub-sections (1) and (3)"⟩,
  ⟨⟨"works-of-defence-act-1903", "2", "(h)"⟩, ⟨"works-of-defence-act-1903", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"works-of-defence-act-1903", "4", ""⟩, ⟨"works-of-defence-act-1903", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"works-of-defence-act-1903", "6", "(1)"⟩, ⟨"works-of-defence-act-1903", "3", "(3)"⟩, "sub-sections (2) to (4)"⟩,
  ⟨⟨"works-of-defence-act-1903", "6", "(2)(a)"⟩, ⟨"works-of-defence-act-1903", "3", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"works-of-defence-act-1903", "7", ""⟩, ⟨"works-of-defence-act-1903", "3", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"works-of-defence-act-1903", "7", "(a)"⟩, ⟨"works-of-defence-act-1903", "39", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"works-of-defence-act-1903", "26", ""⟩, ⟨"works-of-defence-act-1903", "23", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"works-of-defence-act-1903", "26", ""⟩, ⟨"works-of-defence-act-1903", "23", "(1)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"works-of-defence-act-1903", "39", "(2)"⟩, ⟨"works-of-defence-act-1903", "23", "(1)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"works-of-defence-act-1903", "39", "(4)"⟩, ⟨"works-of-defence-act-1903", "7", "(a)"⟩, "clause (a)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"works-of-defence-act-1903", "2", "(h)"⟩, ⟨"works-of-defence-act-1903", "2", "(3)"⟩, "sub-sections (1) and (3)"⟩,
  ⟨⟨"works-of-defence-act-1903", "7", "(a)(i)"⟩, ⟨"works-of-defence-act-1903", "7", "(b)"⟩, "clauses (a) and (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.WorksOfDefenceAct1903
