import IndiaLaw.Corpus.R.GovernorsEmolumentsAllowancesAndPrivilegesAct1982

namespace IndiaLaw.Corpus.R.GovernorsEmolumentsAllowancesAndPrivilegesAct1982
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"governors-emoluments-allowances-and-privileges-act-1982", "4", "(2)"⟩, ⟨"governors-emoluments-allowances-and-privileges-act-1982", "3", ""⟩, "section 3"⟩,
  ⟨⟨"governors-emoluments-allowances-and-privileges-act-1982", "8", "(2)"⟩, ⟨"governors-emoluments-allowances-and-privileges-act-1982", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"governors-emoluments-allowances-and-privileges-act-1982", "8", "(3)"⟩, ⟨"governors-emoluments-allowances-and-privileges-act-1982", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"governors-emoluments-allowances-and-privileges-act-1982", "12", "(2)"⟩, ⟨"governors-emoluments-allowances-and-privileges-act-1982", "12", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"governors-emoluments-allowances-and-privileges-act-1982", "13", "(2)(a)"⟩, ⟨"governors-emoluments-allowances-and-privileges-act-1982", "4", ""⟩, "Section 4"⟩,
  ⟨⟨"governors-emoluments-allowances-and-privileges-act-1982", "13", "(2)(b)"⟩, ⟨"governors-emoluments-allowances-and-privileges-act-1982", "6", ""⟩, "section 6"⟩,
  ⟨⟨"governors-emoluments-allowances-and-privileges-act-1982", "13", "(2)(c)"⟩, ⟨"governors-emoluments-allowances-and-privileges-act-1982", "7", ""⟩, "section 7"⟩,
  ⟨⟨"governors-emoluments-allowances-and-privileges-act-1982", "13", "(2)(d)"⟩, ⟨"governors-emoluments-allowances-and-privileges-act-1982", "8", "(3)"⟩, "sub-section (3) of section 8"⟩,
  ⟨⟨"governors-emoluments-allowances-and-privileges-act-1982", "13", "(2)(e)"⟩, ⟨"governors-emoluments-allowances-and-privileges-act-1982", "9", ""⟩, "section 9"⟩,
  ⟨⟨"governors-emoluments-allowances-and-privileges-act-1982", "13", "(2)(f)"⟩, ⟨"governors-emoluments-allowances-and-privileges-act-1982", "10", ""⟩, "section 10"⟩,
  ⟨⟨"governors-emoluments-allowances-and-privileges-act-1982", "13", "(2)(g)"⟩, ⟨"governors-emoluments-allowances-and-privileges-act-1982", "11", ""⟩, "section 11"⟩,
  ⟨⟨"governors-emoluments-allowances-and-privileges-act-1982", "13", "(2)(h)"⟩, ⟨"governors-emoluments-allowances-and-privileges-act-1982", "12A", ""⟩, "section 12A"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.GovernorsEmolumentsAllowancesAndPrivilegesAct1982
