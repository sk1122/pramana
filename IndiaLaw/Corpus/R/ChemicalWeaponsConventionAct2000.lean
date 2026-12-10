import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ChemicalWeaponsConventionAct2000

namespace IndiaLaw.Corpus.R.ChemicalWeaponsConventionAct2000
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ChemicalWeaponsConventionAct2000.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"chemical-weapons-convention-act-2000", "39", "(a)"⟩, ⟨"chemical-weapons-convention-act-2000", "39", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"chemical-weapons-convention-act-2000", "56", "(2)(c)"⟩, ⟨"chemical-weapons-convention-act-2000", "56", "(6)"⟩, "sub-section (6) of that section"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ChemicalWeaponsConventionAct2000
