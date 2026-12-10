import IndiaLaw.Corpus.R.IndustrialFinanceCorporationTransferOfUndertakingAndRepealAct1993

namespace IndiaLaw.Corpus.R.IndustrialFinanceCorporationTransferOfUndertakingAndRepealAct1993
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"industrial-finance-corporation-transfer-of-undertaking-and-repeal-act-1993", "2", "(a)"⟩, ⟨"industrial-finance-corporation-transfer-of-undertaking-and-repeal-act-1993", "3", ""⟩, "section 3"⟩,
  ⟨⟨"industrial-finance-corporation-transfer-of-undertaking-and-repeal-act-1993", "4", "(2)"⟩, ⟨"industrial-finance-corporation-transfer-of-undertaking-and-repeal-act-1993", "3", ""⟩, "section 3"⟩,
  ⟨⟨"industrial-finance-corporation-transfer-of-undertaking-and-repeal-act-1993", "6", "(3)"⟩, ⟨"industrial-finance-corporation-transfer-of-undertaking-and-repeal-act-1993", "3", ""⟩, "section 3"⟩,
  ⟨⟨"industrial-finance-corporation-transfer-of-undertaking-and-repeal-act-1993", "8", "(2)"⟩, ⟨"industrial-finance-corporation-transfer-of-undertaking-and-repeal-act-1993", "8", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.IndustrialFinanceCorporationTransferOfUndertakingAndRepealAct1993
