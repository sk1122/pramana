import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BiharValueAddedTaxAct2005
import IndiaLaw.Corpus.A.CentralSalesTaxAct1956
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompanySecretariesAct1980
import IndiaLaw.Corpus.A.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.BiharValueAddedTaxAct2005
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BiharValueAddedTaxAct2005.index, IndiaLaw.Corpus.A.CentralSalesTaxAct1956.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompanySecretariesAct1980.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"bihar-value-added-tax-act-2005", "13", "(3)"⟩, ⟨"bihar-value-added-tax-act-2005", "17", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "24", "(8)"⟩, ⟨"bihar-value-added-tax-act-2005", "15", "(2)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "25", "(2)(a)"⟩, ⟨"bihar-value-added-tax-act-2005", "24", "(2)(b)"⟩, "clause (b) of sub-section (2)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "31", "(1)"⟩, ⟨"bihar-value-added-tax-act-2005", "24", "(10)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "56", "(3)"⟩, ⟨"bihar-value-added-tax-act-2005", "56", "(2)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "56", "(3)"⟩, ⟨"bihar-value-added-tax-act-2005", "10", "(1)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "56", "(3)"⟩, ⟨"bihar-value-added-tax-act-2005", "10", "(1)(c)"⟩, "clause (c)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "56", "(3)"⟩, ⟨"bihar-value-added-tax-act-2005", "10", "(4)"⟩, "sub-sections (3) and (4)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "96", "(2)"⟩, ⟨"central-sales-tax-act-1956", "13", "(2)"⟩, "sub-section (2) of section 13"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"bihar-value-added-tax-act-2005", "2", "(j)"⟩, ⟨"central-sales-tax-act-1956", "14", ""⟩, "section 14 of the Central Sales Tax Act, 1956"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "8", ""⟩, ⟨"bihar-value-added-tax-act-2005", "13", "(2)"⟩, "sub-section (2) of section 13"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "20", "(2)(a)"⟩, ⟨"bihar-value-added-tax-act-2005", "20", "(b)"⟩, "clause (b)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "24", "(10)"⟩, ⟨"bihar-value-added-tax-act-2005", "24", "(9)"⟩, "sub-section (9)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "24", "(10)(a)"⟩, ⟨"bihar-value-added-tax-act-2005", "24", "(9)"⟩, "sub-section (9)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "25", "(2)(a)"⟩, ⟨"bihar-value-added-tax-act-2005", "25", "(1)(d)"⟩, "clauses (a) to (d) of sub-section (1)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "35", "(1)(f)"⟩, ⟨"bihar-value-added-tax-act-2005", "13", "(2)"⟩, "sub-section (2) of section 13"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "39", "(4)(i)"⟩, ⟨"bihar-value-added-tax-act-2005", "39", "(ii)"⟩, "clause (i) or clause (ii) or clause (iii)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "39", "(4)(i)"⟩, ⟨"bihar-value-added-tax-act-2005", "39", "(iii)"⟩, "clause (i) or clause (ii) or clause (iii)"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "41", "(2)(b)"⟩, ⟨"central-sales-tax-act-1956", "15", ""⟩, "section 15 of the Central Sales Tax Act, 1956"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "41", "(5)"⟩, ⟨"bihar-value-added-tax-act-2005", "24", "(9)"⟩, "sub-section (9) of section 24"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "55", "(a)"⟩, ⟨"bihar-value-added-tax-act-2005", "59", "/expl1"⟩, "clause (a) of the Explanation to section 59"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "56", "(3)"⟩, ⟨"bihar-value-added-tax-act-2005", "59", "/expl1"⟩, "clause (a) of the Explanation to section 59"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "93", "(2)(e)"⟩, ⟨"bihar-value-added-tax-act-2005", "13", "(2)(a)"⟩, "clause (a) of sub-section (2) of section 13"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "93", "(2)(k)"⟩, ⟨"bihar-value-added-tax-act-2005", "16", "(5)"⟩, "sub-section (5) of section 16"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "93", "(2)(t)"⟩, ⟨"bihar-value-added-tax-act-2005", "24", "(9)"⟩, "sub-section (9) of section 24"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "93", "(2)(w)"⟩, ⟨"bihar-value-added-tax-act-2005", "25", "(3)(b)"⟩, "clause (b) of sub-section (3) of section 25"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "93", "(2)(zzc)"⟩, ⟨"bihar-value-added-tax-act-2005", "56", "(4)(a)"⟩, "clause (a) of sub-section (4) of section 56"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "93", "(2)(zzd)"⟩, ⟨"bihar-value-added-tax-act-2005", "56", "(4)(b)"⟩, "clause (b) of sub-section (4) of section 56"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "93", "(2)(zze)"⟩, ⟨"bihar-value-added-tax-act-2005", "56", "(4)(e)"⟩, "clause (e) of sub-section (4) of section 56"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "93", "(2)(zzf)"⟩, ⟨"bihar-value-added-tax-act-2005", "56", "(4)(f)"⟩, "clause (f) of sub-section (4) of section 56"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "96", "(1)"⟩, ⟨"bihar-value-added-tax-act-2005", "13", "(2)"⟩, "sub-section (2) of section 13"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "100", ""⟩, ⟨"central-sales-tax-act-1956", "14", ""⟩, "clauses (iia), (vii), (viii), (ix) and (x) of section 14 of the Central Sales Tax Act, 1956"⟩,
  ⟨⟨"bihar-value-added-tax-act-2005", "100", "(xiii)"⟩, ⟨"central-sales-tax-act-1956", "14", ""⟩, "section 14 of the Central Sales Tax Act, 1956"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 4 := by decide +kernel

end IndiaLaw.Corpus.R.BiharValueAddedTaxAct2005
