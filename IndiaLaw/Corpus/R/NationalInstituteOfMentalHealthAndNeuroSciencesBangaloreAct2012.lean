import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalInstituteOfMentalHealthAndNeuroSciencesBangaloreAct2012

namespace IndiaLaw.Corpus.R.NationalInstituteOfMentalHealthAndNeuroSciencesBangaloreAct2012
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalInstituteOfMentalHealthAndNeuroSciencesBangaloreAct2012.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", "31", "(1)(c)"⟩, ⟨"national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", "11", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", "31", "(1)(c)"⟩, ⟨"national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", "11", "(5)"⟩, "sub-section (5)"⟩,
  ⟨⟨"national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", "31", "(1)(d)(ii)"⟩, ⟨"national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", "14", "(h)"⟩, "clause (h)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", "31", "(1)(d)(iv)"⟩, ⟨"national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", "31", "(k)"⟩, "clauses (k) and (m)"⟩,
  ⟨⟨"national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", "31", "(1)(d)(iv)"⟩, ⟨"national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", "31", "(m)"⟩, "clauses (k) and (m)"⟩,
  ⟨⟨"national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", "31", "(1)(d)(v)"⟩, ⟨"national-institute-of-mental-health-and-neuro-sciences-bangalore-act-2012", "31", "(l)"⟩, "clause (l)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.NationalInstituteOfMentalHealthAndNeuroSciencesBangaloreAct2012
