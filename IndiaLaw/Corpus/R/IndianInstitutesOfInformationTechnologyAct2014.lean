import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.IndianInstitutesOfInformationTechnologyAct2014
import IndiaLaw.Corpus.A.RightToInformationAct2005

namespace IndiaLaw.Corpus.R.IndianInstitutesOfInformationTechnologyAct2014
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.IndianInstitutesOfInformationTechnologyAct2014.index, IndiaLaw.Corpus.A.RightToInformationAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "7", "(2)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "7", "(1)(j)"⟩, "clause (j)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"indian-institutes-of-information-technology-act-2014", "14", "(3)"⟩, ⟨"indian-institutes-of-information-technology-act-2014", "13", "(2)(h)"⟩, "clause (h) of sub-section (2) of section 13"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.IndianInstitutesOfInformationTechnologyAct2014
