import IndiaLaw.Corpus.R.CriminalProcedureIdentificationAct2022

namespace IndiaLaw.Corpus.R.CriminalProcedureIdentificationAct2022
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"criminal-procedure-identification-act-2022", "8", "(2)(a)"⟩, ⟨"criminal-procedure-identification-act-2022", "3", ""⟩, "section 3"⟩,
  ⟨⟨"criminal-procedure-identification-act-2022", "8", "(2)(b)"⟩, ⟨"criminal-procedure-identification-act-2022", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"criminal-procedure-identification-act-2022", "8", "(2)(c)"⟩, ⟨"criminal-procedure-identification-act-2022", "6", "(1)"⟩, "sub-section (1) of section 6"⟩,
  ⟨⟨"criminal-procedure-identification-act-2022", "10", "(3)"⟩, ⟨"criminal-procedure-identification-act-2022", "10", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"criminal-procedure-identification-act-2022", "10", "(3)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CriminalProcedureIdentificationAct2022
