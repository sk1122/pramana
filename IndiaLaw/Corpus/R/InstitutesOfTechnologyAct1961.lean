import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BanarasHinduUniversityAct1915
import IndiaLaw.Corpus.A.InstitutesOfTechnologyAct1961

namespace IndiaLaw.Corpus.R.InstitutesOfTechnologyAct1961
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BanarasHinduUniversityAct1915.index, IndiaLaw.Corpus.A.InstitutesOfTechnologyAct1961.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"institutes-of-technology-act-1961", "38", "(u)"⟩, ⟨"institutes-of-technology-act-1961", "6", "(1)(e)"⟩, "clauses (e) and (f)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"institutes-of-technology-act-1961", "12", "(3)"⟩, ⟨"institutes-of-technology-act-1961", "11", "(e)"⟩, "clause (e) of section 11"⟩,
  ⟨⟨"institutes-of-technology-act-1961", "12", "(6)"⟩, ⟨"institutes-of-technology-act-1961", "11", "(e)"⟩, "clauses (b) and (e) of section 11"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.InstitutesOfTechnologyAct1961
