import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.RegionalCentreForBiotechnologyAct2016

namespace IndiaLaw.Corpus.R.RegionalCentreForBiotechnologyAct2016
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.RegionalCentreForBiotechnologyAct2016.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"regional-centre-for-biotechnology-act-2016", "20", ""⟩, ⟨"regional-centre-for-biotechnology-act-2016", "13", "(vi)"⟩, "clause (vi) of section 13"⟩,
  ⟨⟨"regional-centre-for-biotechnology-act-2016", "28", ""⟩, ⟨"regional-centre-for-biotechnology-act-2016", "22", "(vii)"⟩, "clause (vii) of section 22"⟩,
  ⟨⟨"regional-centre-for-biotechnology-act-2016", "35", "(2)"⟩, ⟨"regional-centre-for-biotechnology-act-2016", "22", "(vii)"⟩, "clause (vii) of section 22"⟩,
  ⟨⟨"regional-centre-for-biotechnology-act-2016", "41", "(3)(j)"⟩, ⟨"regional-centre-for-biotechnology-act-2016", "13", "(vi)"⟩, "clause (vi) of section 13"⟩,
  ⟨⟨"regional-centre-for-biotechnology-act-2016", "41", "(3)(o)"⟩, ⟨"regional-centre-for-biotechnology-act-2016", "17", "(4)(g)"⟩, "clause (g) of sub-section (4) of section 17"⟩,
  ⟨⟨"regional-centre-for-biotechnology-act-2016", "41", "(3)(u)"⟩, ⟨"regional-centre-for-biotechnology-act-2016", "22", "(vii)"⟩, "clause (vii) of section 22"⟩,
  ⟨⟨"regional-centre-for-biotechnology-act-2016", "41", "(3)(w)"⟩, ⟨"regional-centre-for-biotechnology-act-2016", "23", "(2)(f)"⟩, "clause (f) of sub-section (2) of section 23"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.RegionalCentreForBiotechnologyAct2016
