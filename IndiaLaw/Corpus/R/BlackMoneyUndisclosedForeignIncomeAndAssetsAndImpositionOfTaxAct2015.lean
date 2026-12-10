import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.BlackMoneyUndisclosedForeignIncomeAndAssetsAndImpositionOfTaxAct2015
import IndiaLaw.Corpus.A.CentralBoardsOfRevenueAct1963
import IndiaLaw.Corpus.A.CharteredAccountantsAct1949
import IndiaLaw.Corpus.A.CompaniesAct2013

namespace IndiaLaw.Corpus.R.BlackMoneyUndisclosedForeignIncomeAndAssetsAndImpositionOfTaxAct2015
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.BlackMoneyUndisclosedForeignIncomeAndAssetsAndImpositionOfTaxAct2015.index, IndiaLaw.Corpus.A.CentralBoardsOfRevenueAct1963.index, IndiaLaw.Corpus.A.CharteredAccountantsAct1949.index, IndiaLaw.Corpus.A.CompaniesAct2013.index]

/-- References that resolve only under a looser reading of the words (see `how` in build/corpus-refs.json):
    a wrong level word, a misprint, a section cited earlier in the provision, an Act named later in the sentence. -/
def loose : List Ref := [
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "38", "(2)"⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "73", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "69", "(1)(a)"⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "59", "(b)"⟩, "clause (a) or clause (b)"⟩]

theorem loose_resolve : loose.all (Ref.resolves ix) = true := by decide +kernel

/-- References that do not resolve in the model. NOT findings about the law: the model is loaded from a copy
    (lexifina/india-law) that drops or merges sections, and the reader misses context. A reference becomes a finding
    only once checked against the official text; those are proved in IndiaLaw/Findings. -/
def unresolved : List Ref := [
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "4", "(2)"⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "43C", ""⟩, "section 43C or section 57"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "34", "(4)(a)"⟩, ⟨"companies-act-2013", "34", "(iii)"⟩, "clause (iii)"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "34", "(4)(a)"⟩, ⟨"companies-act-2013", "325", ""⟩, "sub-section (1) of section 325 of the Companies Act, 2013"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "34", "(8)(b)"⟩, ⟨"companies-act-2013", "325", ""⟩, "section 325 of the Companies Act, 2013"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "43", ""⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "42", "/expl1"⟩, "the Explanation to section 42"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "69", "(1)(a)"⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "69", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "69", "(1)(a)"⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "69", "(I)"⟩, "clause (I)"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "69", "(1)(a)"⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "69", "(II)"⟩, "clause (II)"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "71", "(a)(i)"⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "9", "(3)"⟩, "sub-section (3) of section 9"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "71", "(a)(i)"⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "12A", ""⟩, "sub-section (6) of section 12A"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "72", "(a)"⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "69", "(1)/expl1"⟩, "the Explanation to sub-section (1) of section 69"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "74", "(2)"⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "66A", "/expl1"⟩, "the Explanation to section 66A"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "85", "(2)(i)"⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "74", "(1)(d)"⟩, "clause (d) of sub-section (1) of section 74"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "85", "(2)(k)"⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "78", "(3)(f)"⟩, "clause (f) of sub-section (3) of section 78"⟩,
  ⟨⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "87", ""⟩, ⟨"black-money-undisclosed-foreign-income-and-assets-and-imposition-of-tax-act-2015", "87", "(c)(1)"⟩, "sub-clause (1) of clause (c)"⟩]

theorem unresolved_in_model : unresolved.all (fun r => !r.resolves ix) = true := by decide +kernel

/-- Of those, the ones that cite a section the model of the cited Act does not have. -/
theorem unresolved_no_section : (unresolved.filter (Ref.noSection ix)).length = 5 := by decide +kernel

end IndiaLaw.Corpus.R.BlackMoneyUndisclosedForeignIncomeAndAssetsAndImpositionOfTaxAct2015
