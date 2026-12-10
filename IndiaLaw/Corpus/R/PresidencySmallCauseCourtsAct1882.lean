import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.LegalPractitionersAct1879
import IndiaLaw.Corpus.A.LimitationAct1963
import IndiaLaw.Corpus.A.PresidencySmallCauseCourtsAct1882

namespace IndiaLaw.Corpus.R.PresidencySmallCauseCourtsAct1882
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.LegalPractitionersAct1879.index, IndiaLaw.Corpus.A.LimitationAct1963.index, IndiaLaw.Corpus.A.PresidencySmallCauseCourtsAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"presidency-small-cause-courts-act-1882", "18", ""⟩, ⟨"presidency-small-cause-courts-act-1882", "19", "(a)"⟩, "clauses (a) and (c)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"presidency-small-cause-courts-act-1882", "6", ""⟩, ⟨"legal-practitioners-act-1879", "6", ""⟩, "section 6 of the Legal Practitioners Act, 1879"⟩,
  ⟨⟨"presidency-small-cause-courts-act-1882", "18", ""⟩, ⟨"presidency-small-cause-courts-act-1882", "18", "(c)"⟩, "clauses (a) and (c)"⟩,
  ⟨⟨"presidency-small-cause-courts-act-1882", "74", ""⟩, ⟨"presidency-small-cause-courts-act-1882", "42A", ""⟩, "section 42A"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.PresidencySmallCauseCourtsAct1882
