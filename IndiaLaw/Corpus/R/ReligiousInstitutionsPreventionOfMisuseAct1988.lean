import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ArmsAct1959
import IndiaLaw.Corpus.A.ReligiousInstitutionsPreventionOfMisuseAct1988

namespace IndiaLaw.Corpus.R.ReligiousInstitutionsPreventionOfMisuseAct1988
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ArmsAct1959.index, IndiaLaw.Corpus.A.ReligiousInstitutionsPreventionOfMisuseAct1988.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"religious-institutions-prevention-of-misuse-act-1988", "2", "(a)"⟩, ⟨"arms-act-1959", "2", "(1)(b)"⟩, "clause (b) of sub-section (1) of section 2 of the Arms Act, 1959"⟩,
  ⟨⟨"religious-institutions-prevention-of-misuse-act-1988", "2", "(b)"⟩, ⟨"arms-act-1959", "2", "(1)(c)"⟩, "clause (c) of sub-section (1) of section 2 of the Arms Act, 1959"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ReligiousInstitutionsPreventionOfMisuseAct1988
