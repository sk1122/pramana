import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.Bnss
import IndiaLaw.Corpus.A.Bsa
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.InformationTechnologyAct2000

namespace IndiaLaw.Corpus.R.Bsa
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.Bnss.index, IndiaLaw.Corpus.A.Bsa.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"bsa", "108", "/ill(c)"⟩, ⟨"bns", "122", "(2)"⟩, "sub-section (2) of section 122"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.Bsa
