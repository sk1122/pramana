import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GuardiansAndWardsAct1890

namespace IndiaLaw.Corpus.R.GuardiansAndWardsAct1890
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GuardiansAndWardsAct1890.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"guardians-and-wards-act-1890", "45", "(1)(a)"⟩, ⟨"guardians-and-wards-act-1890", "41", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"guardians-and-wards-act-1890", "47", "(a)"⟩, ⟨"guardians-and-wards-act-1890", "9", "(3)"⟩, "sub-section (3)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"guardians-and-wards-act-1890", "45", "(1)(a)"⟩, ⟨"guardians-and-wards-act-1890", "34", "(d)"⟩, "clause (d) of that section"⟩,
  ⟨⟨"guardians-and-wards-act-1890", "50", "(1)(d)"⟩, ⟨"guardians-and-wards-act-1890", "34", "(d)"⟩, "clauses (a), (b), (c) and (d) of section 34"⟩,
  ⟨⟨"guardians-and-wards-act-1890", "50", "(2)"⟩, ⟨"guardians-and-wards-act-1890", "50", "(1)(1)"⟩, "clauses (a) and (1) of sub-section (1)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.GuardiansAndWardsAct1890
