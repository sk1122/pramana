import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ImmoralTrafficPreventionAct1956

namespace IndiaLaw.Corpus.R.ImmoralTrafficPreventionAct1956
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ImmoralTrafficPreventionAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"immoral-traffic-prevention-act-1956", "3", "(2A)"⟩, ⟨"immoral-traffic-prevention-act-1956", "3", "(2)(b)"⟩, "clause (a) or clause (b) of that sub-section"⟩,
  ⟨⟨"immoral-traffic-prevention-act-1956", "3", "(3)"⟩, ⟨"immoral-traffic-prevention-act-1956", "3", "(2)(b)"⟩, "clause (a) or clause (b) of sub-section (2)"⟩,
  ⟨⟨"immoral-traffic-prevention-act-1956", "18", "(5)"⟩, ⟨"immoral-traffic-prevention-act-1956", "3", "(2)(b)"⟩, "clause (b) of sub-section (2) of section 3"⟩,
  ⟨⟨"immoral-traffic-prevention-act-1956", "18", "(5)"⟩, ⟨"immoral-traffic-prevention-act-1956", "7", "(2)(c)"⟩, "clause (c) of sub-section (2) of section 7"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ImmoralTrafficPreventionAct1956
