import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ProvincialSmallCauseCourtsAct1887

namespace IndiaLaw.Corpus.R.ProvincialSmallCauseCourtsAct1887
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ProvincialSmallCauseCourtsAct1887.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"provincial-small-cause-courts-act-1887", "18", "(1)"⟩, ⟨"provincial-small-cause-courts-act-1887", "12", "(3)"⟩, "sub-sections (3) and (4)"⟩,
  ⟨⟨"provincial-small-cause-courts-act-1887", "18", "(1)"⟩, ⟨"provincial-small-cause-courts-act-1887", "12", "(4)"⟩, "sub-sections (3) and (4)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ProvincialSmallCauseCourtsAct1887
