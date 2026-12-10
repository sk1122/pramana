import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.ExportImportBankOfIndiaAct1981
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934

namespace IndiaLaw.Corpus.R.ExportImportBankOfIndiaAct1981
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.ExportImportBankOfIndiaAct1981.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index]

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"export-import-bank-of-india-act-1981", "12", "(1)(b)(iii)"⟩, ⟨"reserve-bank-of-india-act-1934", "46C", ""⟩, "section 46C of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"export-import-bank-of-india-act-1981", "36", ""⟩, ⟨"export-import-bank-of-india-act-1981", "34A", ""⟩, "section 34A and section 36AD thereof"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.ExportImportBankOfIndiaAct1981
