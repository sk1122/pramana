import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.SurrogacyRegulationAct2021

namespace IndiaLaw.Corpus.R.SurrogacyRegulationAct2021
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.SurrogacyRegulationAct2021.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"surrogacy-regulation-act-2021", "38", "(2)"⟩, ⟨"surrogacy-regulation-act-2021", "38", "(1)(g)"⟩, "clauses (a) to (g) of sub-section (1)"⟩,
  ⟨⟨"surrogacy-regulation-act-2021", "50", "(2)(g)"⟩, ⟨"surrogacy-regulation-act-2021", "6", "(ii)"⟩, "clause (ii) of section 6"⟩,
  ⟨⟨"surrogacy-regulation-act-2021", "50", "(2)(r)"⟩, ⟨"surrogacy-regulation-act-2021", "25", "(g)"⟩, "clause (g) of section 25"⟩,
  ⟨⟨"surrogacy-regulation-act-2021", "50", "(2)(t)"⟩, ⟨"surrogacy-regulation-act-2021", "26", "(iv)"⟩, "clause (iv) of section 26"⟩,
  ⟨⟨"surrogacy-regulation-act-2021", "50", "(2)(v)"⟩, ⟨"surrogacy-regulation-act-2021", "28", ""⟩, "clause (b) of sub-section (1) of section 28"⟩,
  ⟨⟨"surrogacy-regulation-act-2021", "50", "(2)(z)"⟩, ⟨"surrogacy-regulation-act-2021", "37", "(1)(d)"⟩, "clause (d) of sub-section (1) of section 37"⟩,
  ⟨⟨"surrogacy-regulation-act-2021", "50", "(2)(zb)"⟩, ⟨"surrogacy-regulation-act-2021", "44", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 44"⟩,
  ⟨⟨"surrogacy-regulation-act-2021", "51", "(a)"⟩, ⟨"surrogacy-regulation-act-2021", "4", "(v)(d)"⟩, "sub-clause (d) of clause (v) of section 4"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.SurrogacyRegulationAct2021
