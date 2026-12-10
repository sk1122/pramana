import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AdministrativeTribunalsAct1985

namespace IndiaLaw.Corpus.R.AdministrativeTribunalsAct1985
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AdministrativeTribunalsAct1985.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"administrative-tribunals-act-1985", "14", "(1)(c)"⟩, ⟨"administrative-tribunals-act-1985", "14", "(b)(ii)"⟩, "sub-clause (ii) or sub-clause (iii) of clause (b)"⟩,
  ⟨⟨"administrative-tribunals-act-1985", "14", "(1)(c)"⟩, ⟨"administrative-tribunals-act-1985", "14", "(b)(iii)"⟩, "sub-clause (ii) or sub-clause (iii) of clause (b)"⟩,
  ⟨⟨"administrative-tribunals-act-1985", "21", "(1)(b)"⟩, ⟨"administrative-tribunals-act-1985", "20", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 20"⟩,
  ⟨⟨"administrative-tribunals-act-1985", "24", "(a)"⟩, ⟨"administrative-tribunals-act-1985", "24", "(b)"⟩, "clauses (a) and (b)"⟩,
  ⟨⟨"administrative-tribunals-act-1985", "35", "(2)(a)"⟩, ⟨"administrative-tribunals-act-1985", "5", "(4)(d)"⟩, "clause (d) of sub-section (4) of section 5"⟩,
  ⟨⟨"administrative-tribunals-act-1985", "35", "(2)(e)"⟩, ⟨"administrative-tribunals-act-1985", "22", "(3)(i)"⟩, "clause (i) of sub-section (3) of that section"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.AdministrativeTribunalsAct1985
