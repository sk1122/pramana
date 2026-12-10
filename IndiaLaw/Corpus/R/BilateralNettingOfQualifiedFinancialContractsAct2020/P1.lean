import IndiaLaw.Corpus.R.BilateralNettingOfQualifiedFinancialContractsAct2020

namespace IndiaLaw.Corpus.R.BilateralNettingOfQualifiedFinancialContractsAct2020
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "2", "(1)(d)(i)"⟩, ⟨"reserve-bank-of-india-act-1934", "2", "(e)"⟩, "clause (e) of section 2 of the Reserve Bank of India Act, 1934"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "2", "(1)(e)"⟩, ⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "6", ""⟩, "section 6"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "2", "(1)(n)"⟩, ⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "4", "(a)"⟩, "clause (a) of section 4"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "2", "(1)(o)(v)"⟩, ⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "4", "(b)"⟩, "clause (b) of section 4"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "5", "(1)(a)"⟩, ⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "6", ""⟩, "section 6"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "6", "(2)(b)"⟩, ⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "6", "(2)(a)"⟩, "clause (a)"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "6", "(2)(b)"⟩, ⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "6", "(2)(b)"⟩, "clause (b)"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "8", "(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "43", "(4)"⟩, "sub-section (4) of section 43 of the Insolvency and Bankruptcy Code, 2016"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "8", "(a)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "46", "(1)"⟩, "sub-section (1) of section 46 of the said Code"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "9", "(2)"⟩, ⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "11", "(2)"⟩, ⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "2", ""⟩, "sections 2"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "11", "(2)"⟩, ⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "3", ""⟩, "section 3"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "11", "(2)"⟩, ⟨"securities-and-exchange-board-of-india-act-1992", "3", ""⟩, "section 3 of the Securities and Exchange Board of India Act, 1992"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "11", "(2)"⟩, ⟨"insurance-regulatory-and-development-authority-act-1999", "3", ""⟩, "section 3 of the Insurance Regulatory and Development Authority Act, 1999"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "11", "(2)"⟩, ⟨"pension-fund-regulatory-and-development-authority-act-2013", "3", ""⟩, "section 3 of the Pension Fund Regulatory and Development Authority Act, 2013"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "11", "(2)"⟩, ⟨"international-financial-services-centres-authority-act-2019", "4", ""⟩, "section 4 of the International Financial Services Centres Authority Act, 2019"⟩,
  ⟨⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "11", "(2)"⟩, ⟨"bilateral-netting-of-qualified-financial-contracts-act-2020", "6", ""⟩, "sections 6"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.BilateralNettingOfQualifiedFinancialContractsAct2020
