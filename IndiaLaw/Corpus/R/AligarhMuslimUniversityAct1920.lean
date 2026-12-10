import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.AligarhMuslimUniversityAct1920

namespace IndiaLaw.Corpus.R.AligarhMuslimUniversityAct1920
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.AligarhMuslimUniversityAct1920.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"aligarh-muslim-university-act-1920", "29", "(2)(i)"⟩, ⟨"aligarh-muslim-university-act-1920", "29", "(1)(k)"⟩, "clauses (k) and (p)"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "29", "(2)(i)"⟩, ⟨"aligarh-muslim-university-act-1920", "29", "(1)(p)"⟩, "clauses (k) and (p)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"aligarh-muslim-university-act-1920", "22", "(1)"⟩, ⟨"aligarh-muslim-university-act-1920", "20B", ""⟩, "Sections 20A and 20B"⟩,
  ⟨⟨"aligarh-muslim-university-act-1920", "22", "(1)"⟩, ⟨"aligarh-muslim-university-act-1920", "20C", ""⟩, "sections 20B and 20C"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.AligarhMuslimUniversityAct1920
