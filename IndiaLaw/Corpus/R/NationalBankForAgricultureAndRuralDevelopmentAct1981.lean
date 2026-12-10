import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.NationalBankForAgricultureAndRuralDevelopmentAct1981
import IndiaLaw.Corpus.A.RegionalRuralBanksAct1976
import IndiaLaw.Corpus.A.RegistrationAct1908
import IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934

namespace IndiaLaw.Corpus.R.NationalBankForAgricultureAndRuralDevelopmentAct1981
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.NationalBankForAgricultureAndRuralDevelopmentAct1981.index, IndiaLaw.Corpus.A.RegionalRuralBanksAct1976.index, IndiaLaw.Corpus.A.RegistrationAct1908.index, IndiaLaw.Corpus.A.ReserveBankOfIndiaAct1934.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"national-bank-for-agriculture-and-rural-development-act-1981", "6", "(2)"⟩, ⟨"national-bank-for-agriculture-and-rural-development-act-1981", "6", "(1)(f)"⟩, "clause (f)"⟩,
  ⟨⟨"national-bank-for-agriculture-and-rural-development-act-1981", "50", "(7)"⟩, ⟨"national-bank-for-agriculture-and-rural-development-act-1981", "16", "(4)"⟩, "sub-sections (3) to (6)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"national-bank-for-agriculture-and-rural-development-act-1981", "18", "(1)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "46A", ""⟩, "section 46A of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"national-bank-for-agriculture-and-rural-development-act-1981", "18", "(1)(a)"⟩, ⟨"reserve-bank-of-india-act-1934", "46B", ""⟩, "section 46B of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"national-bank-for-agriculture-and-rural-development-act-1981", "18", "(2)"⟩, ⟨"reserve-bank-of-india-act-1934", "18", "(4)(a)"⟩, "sub-clause (a) of clause (4) of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"national-bank-for-agriculture-and-rural-development-act-1981", "28", "(2)"⟩, ⟨"national-bank-for-agriculture-and-rural-development-act-1981", "28", "(a)"⟩, "clause (a) or clause (c)"⟩,
  ⟨⟨"national-bank-for-agriculture-and-rural-development-act-1981", "28", "(2)"⟩, ⟨"national-bank-for-agriculture-and-rural-development-act-1981", "28", "(c)"⟩, "clause (a) or clause (c)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 2 := by decide +kernel

end IndiaLaw.Corpus.R.NationalBankForAgricultureAndRuralDevelopmentAct1981
