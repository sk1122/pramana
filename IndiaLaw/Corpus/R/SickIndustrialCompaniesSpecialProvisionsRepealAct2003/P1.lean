import IndiaLaw.Corpus.R.SickIndustrialCompaniesSpecialProvisionsRepealAct2003

namespace IndiaLaw.Corpus.R.SickIndustrialCompaniesSpecialProvisionsRepealAct2003
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "4", "(b)"⟩, ⟨"insolvency-and-bankruptcy-code-2016", "31", "(1)"⟩, "sub-section (1) of section 31 of the Insolvency and Bankruptcy Code, 2016"⟩,
  ⟨⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "4", "(b)"⟩, ⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "4", "(e)"⟩, "clauses (e) and (f)"⟩,
  ⟨⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "4", "(b)"⟩, ⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "4", "(f)"⟩, "clauses (e) and (f)"⟩,
  ⟨⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "5", "(2)"⟩, ⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "4", ""⟩, "section 4"⟩,
  ⟨⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "5", "(2)"⟩, ⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "5", "(2)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩,
  ⟨⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "6", "(2)(a)"⟩, ⟨"sick-industrial-companies-special-provisions-repeal-act-2003", "4", "(a)"⟩, "clause (a) of section 4"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SickIndustrialCompaniesSpecialProvisionsRepealAct2003
