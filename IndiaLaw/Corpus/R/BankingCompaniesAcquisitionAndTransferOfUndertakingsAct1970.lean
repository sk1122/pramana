import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BankingCompaniesAcquisitionAndTransferOfUndertakingsAct1970
import IndiaLaw.Corpus.A.BankingRegulationAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.DepositoriesAct1996

namespace IndiaLaw.Corpus.R.BankingCompaniesAcquisitionAndTransferOfUndertakingsAct1970
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BankingCompaniesAcquisitionAndTransferOfUndertakingsAct1970.index, IndiaLaw.Corpus.A.BankingRegulationAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.DepositoriesAct1996.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "3", "(6)(a)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "3", "(2F)(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "3", "(6)(a)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "3", "(2F)(i)"⟩, "clause (i)"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "7", "(4)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "9", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "9", "(3A)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "9", "(3)(h)"⟩, "clause (h)"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "20", "(4)(a)(ii)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "2", "(g)"⟩, "clause (g)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "3", "(2BBB)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "3", "(2BBA)"⟩, "sub-section (2BB) or sub-section (2BBA)"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "3", "(5)"⟩, ⟨"banking-regulation-act-1949", "5", "(b)"⟩, "clause (b) of section 5 of the Banking Regulation Act, 1949"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "6", "(2)(a)(i)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "6", "(ii)"⟩, "sub-clause (i) or sub-clause (ii)"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "6", "(2)(a)(i)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "6", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "6", "(2)(a)(i)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "6", "(b)(i)"⟩, "sub-clause (i) of clause (b)"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "6", "(3)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "6", "(2)(b)"⟩, "clause (b) of that sub-section"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "6", "(5)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "6", "(2)(b)(i)"⟩, "sub-clause (i) of clause (b) of sub-section (2)"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "9", "(3)(i)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "9", "(I)"⟩, "sub-clause (I) or sub-clause (II) or sub-clause (III)"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "9", "(3)(i)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "9", "(II)"⟩, "sub-clause (I) or sub-clause (II) or sub-clause (III)"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "9", "(3)(i)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "9", "(III)"⟩, "sub-clause (I) or sub-clause (II) or sub-clause (III)"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "10A", "(1)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "10", "(7A)"⟩, "sub-section (7A) of section 10"⟩,
  ⟨⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "20", "(1)(d)"⟩, ⟨"banking-companies-acquisition-and-transfer-of-undertakings-act-1970", "20", "(e)"⟩, "clause (e)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.BankingCompaniesAcquisitionAndTransferOfUndertakingsAct1970
