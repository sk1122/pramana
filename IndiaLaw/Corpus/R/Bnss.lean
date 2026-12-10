import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.Bnss
import IndiaLaw.Corpus.A.Bsa
import IndiaLaw.Corpus.A.CattleTrespassAct1871
import IndiaLaw.Corpus.A.CustomsAct1962
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.ProtectionOfChildrenFromSexualOffencesAct2012

namespace IndiaLaw.Corpus.R.Bnss
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.Bnss.index, IndiaLaw.Corpus.A.Bsa.index, IndiaLaw.Corpus.A.CattleTrespassAct1871.index, IndiaLaw.Corpus.A.CustomsAct1962.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.ProtectionOfChildrenFromSexualOffencesAct2012.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"bnss", "286", "(f)"⟩, ⟨"bnss", "283", "(1)(b)(i)"⟩, "clause (i), clause (ii) or clause (iii) of sub-section (1) of section 283"⟩,
  ⟨⟨"bnss", "286", "(f)"⟩, ⟨"bnss", "283", "(1)(b)(ii)"⟩, "clause (i), clause (ii) or clause (iii) of sub-section (1) of section 283"⟩,
  ⟨⟨"bnss", "286", "(f)"⟩, ⟨"bnss", "283", "(1)(b)(iii)"⟩, "clause (i), clause (ii) or clause (iii) of sub-section (1) of section 283"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.Bnss
