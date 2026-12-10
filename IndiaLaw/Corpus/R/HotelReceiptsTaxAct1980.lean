import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.HotelReceiptsTaxAct1980

namespace IndiaLaw.Corpus.R.HotelReceiptsTaxAct1980
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.HotelReceiptsTaxAct1980.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"hotel-receipts-tax-act-1980", "2", "(10)(a)"⟩, ⟨"hotel-receipts-tax-act-1980", "2", "(b)"⟩, "sub-clauses (a) and (b)"⟩,
  ⟨⟨"hotel-receipts-tax-act-1980", "12", "(1)(i)"⟩, ⟨"hotel-receipts-tax-act-1980", "12", "(ii)"⟩, "clause (ii)"⟩,
  ⟨⟨"hotel-receipts-tax-act-1980", "13", "(a)"⟩, ⟨"hotel-receipts-tax-act-1980", "13", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"hotel-receipts-tax-act-1980", "15", "(1)(a)(ii)"⟩, ⟨"hotel-receipts-tax-act-1980", "15", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"hotel-receipts-tax-act-1980", "15", "(1)(a)(iii)"⟩, ⟨"hotel-receipts-tax-act-1980", "15", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"hotel-receipts-tax-act-1980", "16", "(a)(ii)"⟩, ⟨"hotel-receipts-tax-act-1980", "16", "(b)"⟩, "clause (b)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 0 := by decide +kernel

end IndiaLaw.Corpus.R.HotelReceiptsTaxAct1980
