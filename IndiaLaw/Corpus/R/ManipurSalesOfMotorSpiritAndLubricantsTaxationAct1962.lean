import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CentralSalesTaxAct1956
import IndiaLaw.Corpus.A.ManipurSalesOfMotorSpiritAndLubricantsTaxationAct1962

namespace IndiaLaw.Corpus.R.ManipurSalesOfMotorSpiritAndLubricantsTaxationAct1962
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CentralSalesTaxAct1956.index, IndiaLaw.Corpus.A.ManipurSalesOfMotorSpiritAndLubricantsTaxationAct1962.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", "6", "(1)(a)(i)"⟩, ⟨"manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", "6", "(b)"⟩, "clause (b), clause (c) or clause (d)"⟩,
  ⟨⟨"manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", "6", "(1)(a)(i)"⟩, ⟨"manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", "6", "(c)"⟩, "clause (b), clause (c) or clause (d)"⟩,
  ⟨⟨"manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", "6", "(1)(a)(i)"⟩, ⟨"manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", "6", "(d)"⟩, "clause (b), clause (c) or clause (d)"⟩,
  ⟨⟨"manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", "13", "(1)(a)(i)"⟩, ⟨"manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", "13", "(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", "13", "(1)(a)(ii)"⟩, ⟨"manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", "13", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", "13", "(1)(a)(iii)"⟩, ⟨"manipur-sales-of-motor-spirit-and-lubricants-taxation-act-1962", "13", "(d)"⟩, "clause (d)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.ManipurSalesOfMotorSpiritAndLubricantsTaxationAct1962
