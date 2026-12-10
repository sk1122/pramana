import IndiaLaw.Corpus.R.IndustrialReconstructionBankTransferOfUndertakingsAndRepealAct1997

namespace IndiaLaw.Corpus.R.IndustrialReconstructionBankTransferOfUndertakingsAndRepealAct1997
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"industrial-reconstruction-bank-transfer-of-undertakings-and-repeal-act-1997", "2", "(a)"⟩, ⟨"industrial-reconstruction-bank-transfer-of-undertakings-and-repeal-act-1997", "3", ""⟩, "section 3"⟩,
  ⟨⟨"industrial-reconstruction-bank-transfer-of-undertakings-and-repeal-act-1997", "4", "(2)"⟩, ⟨"industrial-reconstruction-bank-transfer-of-undertakings-and-repeal-act-1997", "3", ""⟩, "section 3"⟩,
  ⟨⟨"industrial-reconstruction-bank-transfer-of-undertakings-and-repeal-act-1997", "5", "(2)"⟩, ⟨"industrial-reconstruction-bank-transfer-of-undertakings-and-repeal-act-1997", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"industrial-reconstruction-bank-transfer-of-undertakings-and-repeal-act-1997", "7", "(2)"⟩, ⟨"industrial-reconstruction-bank-transfer-of-undertakings-and-repeal-act-1997", "3", ""⟩, "section 3"⟩,
  ⟨⟨"industrial-reconstruction-bank-transfer-of-undertakings-and-repeal-act-1997", "9", "(2)"⟩, ⟨"industrial-reconstruction-bank-transfer-of-undertakings-and-repeal-act-1997", "9", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndustrialReconstructionBankTransferOfUndertakingsAndRepealAct1997
