import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.DepositoriesAct1996
import IndiaLaw.Corpus.A.IndianTrustsAct1882
import IndiaLaw.Corpus.A.LifeInsuranceCorporationAct1956
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934
import IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989
import IndiaLaw.Corpus.A.StateFinancialCorporationsAct1951
import IndiaLaw.Corpus.A.TransferOfPropertyAct1882

namespace IndiaLaw.Corpus.R.SmallIndustriesDevelopmentBankOfIndiaAct1989
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.DepositoriesAct1996.index, IndiaLaw.Corpus.A.IndianTrustsAct1882.index, IndiaLaw.Corpus.A.LifeInsuranceCorporationAct1956.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index, IndiaLaw.Corpus.A.SmallIndustriesDevelopmentBankOfIndiaAct1989.index, IndiaLaw.Corpus.A.StateFinancialCorporationsAct1951.index, IndiaLaw.Corpus.A.TransferOfPropertyAct1882.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"small-industries-development-bank-of-india-act-1989", "2", "(o)"⟩, ⟨"state-financial-corporations-act-1951", "3A", ""⟩, "section 3 or section 3A"⟩,
  ⟨⟨"small-industries-development-bank-of-india-act-1989", "41", "(3)"⟩, ⟨"transfer-of-property-act-1882", "69", "(1)(c)"⟩, "clause (a) and clause (c) of sub-section (1)"⟩,
  ⟨⟨"small-industries-development-bank-of-india-act-1989", "41", "(4)"⟩, ⟨"transfer-of-property-act-1882", "69", "(1)(b)"⟩, "clause (b) of sub-section (1)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"small-industries-development-bank-of-india-act-1989", "15", "(1)(b)(iii)"⟩, ⟨"reserve-bank-of-india-act-1934", "46C", ""⟩, "section 46C of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"small-industries-development-bank-of-india-act-1989", "41", "(10)(d)"⟩, ⟨"small-industries-development-bank-of-india-act-1989", "41", "(e)"⟩, "clause (e)"⟩,
  ⟨⟨"small-industries-development-bank-of-india-act-1989", "49", ""⟩, ⟨"small-industries-development-bank-of-india-act-1989", "34A", ""⟩, "section 34A and section 36AD thereof"⟩,
  ⟨⟨"small-industries-development-bank-of-india-act-1989", "52", "(2)(ae)"⟩, ⟨"small-industries-development-bank-of-india-act-1989", "20B", "(1)(iv)"⟩, "clause (iv) of sub-section (1) of section 20B"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.SmallIndustriesDevelopmentBankOfIndiaAct1989
