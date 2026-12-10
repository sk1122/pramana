import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ElectricityAct2003
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.IndustrialRelationsCode2020
import IndiaLaw.Corpus.A.TribunalsReformsAct2026

namespace IndiaLaw.Corpus.R.TribunalsReformsAct2026
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ElectricityAct2003.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.IndustrialRelationsCode2020.index, IndiaLaw.Corpus.A.TribunalsReformsAct2026.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"tribunals-reforms-act-2026", "6", "(3)"⟩, ⟨"tribunals-reforms-act-2026", "6", "(2)(d)"⟩, "clause (d) or clause (e) of sub-section (2)"⟩,
  ⟨⟨"tribunals-reforms-act-2026", "6", "(3)"⟩, ⟨"tribunals-reforms-act-2026", "6", "(2)(e)"⟩, "clause (d) or clause (e) of sub-section (2)"⟩,
  ⟨⟨"tribunals-reforms-act-2026", "16", "(2)"⟩, ⟨"tribunals-reforms-act-2026", "16", "(1)(d)"⟩, "clauses (d) to (g) of sub-section (1)"⟩,
  ⟨⟨"tribunals-reforms-act-2026", "16", "(2)"⟩, ⟨"tribunals-reforms-act-2026", "16", "(1)(e)"⟩, "clauses (d) to (g) of sub-section (1)"⟩,
  ⟨⟨"tribunals-reforms-act-2026", "16", "(2)"⟩, ⟨"tribunals-reforms-act-2026", "16", "(1)(f)"⟩, "clauses (d) to (g) of sub-section (1)"⟩,
  ⟨⟨"tribunals-reforms-act-2026", "16", "(2)"⟩, ⟨"tribunals-reforms-act-2026", "16", "(1)(g)"⟩, "clauses (d) to (g) of sub-section (1)"⟩,
  ⟨⟨"tribunals-reforms-act-2026", "16", "(3)"⟩, ⟨"tribunals-reforms-act-2026", "16", "(1)(d)"⟩, "clauses (d) to (g) of sub-section (1)"⟩,
  ⟨⟨"tribunals-reforms-act-2026", "16", "(3)"⟩, ⟨"tribunals-reforms-act-2026", "16", "(1)(e)"⟩, "clauses (d) to (g) of sub-section (1)"⟩,
  ⟨⟨"tribunals-reforms-act-2026", "16", "(3)"⟩, ⟨"tribunals-reforms-act-2026", "16", "(1)(f)"⟩, "clauses (d) to (g) of sub-section (1)"⟩,
  ⟨⟨"tribunals-reforms-act-2026", "16", "(3)"⟩, ⟨"tribunals-reforms-act-2026", "16", "(1)(g)"⟩, "clauses (d) to (g) of sub-section (1)"⟩,
  ⟨⟨"tribunals-reforms-act-2026", "24", "(4)(b)"⟩, ⟨"electricity-act-2003", "117A", ""⟩, "section 117A of the Electricity Act, 2003"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.TribunalsReformsAct2026
