import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.GuardiansAndWardsAct1890
import IndiaLaw.Corpus.A.HinduMinorityAndGuardianshipAct1956

namespace IndiaLaw.Corpus.R.HinduMinorityAndGuardianshipAct1956
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.GuardiansAndWardsAct1890.index, IndiaLaw.Corpus.A.HinduMinorityAndGuardianshipAct1956.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"hindu-minority-and-guardianship-act-1956", "8", "(5)(a)"⟩, ⟨"hindu-minority-and-guardianship-act-1956", "4A", ""⟩, "section 4A thereof"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 1 := by decide +kernel

end IndiaLaw.Corpus.R.HinduMinorityAndGuardianshipAct1956
