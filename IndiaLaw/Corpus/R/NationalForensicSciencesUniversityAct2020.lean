import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.NationalForensicSciencesUniversityAct2020
import IndiaLaw.Corpus.A.RightToInformationAct2005

namespace IndiaLaw.Corpus.R.NationalForensicSciencesUniversityAct2020
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.NationalForensicSciencesUniversityAct2020.index, IndiaLaw.Corpus.A.RightToInformationAct2005.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"national-forensic-sciences-university-act-2020", "28", "(3)"⟩, ⟨"national-forensic-sciences-university-act-2020", "28", "(1)(b)"⟩, "clauses (b), (d) and (e)"⟩,
  ⟨⟨"national-forensic-sciences-university-act-2020", "28", "(3)"⟩, ⟨"national-forensic-sciences-university-act-2020", "28", "(1)(d)"⟩, "clauses (b), (d) and (e)"⟩,
  ⟨⟨"national-forensic-sciences-university-act-2020", "28", "(3)"⟩, ⟨"national-forensic-sciences-university-act-2020", "28", "(1)(e)"⟩, "clauses (b), (d) and (e)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.NationalForensicSciencesUniversityAct2020
