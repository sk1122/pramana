import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.RehabilitationFinanceAdministrationAct1948

namespace IndiaLaw.Corpus.R.RehabilitationFinanceAdministrationAct1948
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.RehabilitationFinanceAdministrationAct1948.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"rehabilitation-finance-administration-act-1948", "6", "(2)"⟩, ⟨"rehabilitation-finance-administration-act-1948", "4", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 4"⟩,
  ⟨⟨"rehabilitation-finance-administration-act-1948", "11", "(1)(a)"⟩, ⟨"rehabilitation-finance-administration-act-1948", "11", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"rehabilitation-finance-administration-act-1948", "12", "(b)"⟩, ⟨"rehabilitation-finance-administration-act-1948", "11", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 11"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.RehabilitationFinanceAdministrationAct1948
