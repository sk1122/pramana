import IndiaLaw.Corpus.R.CharitableEndowmentsAct1890

namespace IndiaLaw.Corpus.R.CharitableEndowmentsAct1890
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"charitable-endowments-act-1890", "4", "(1)"⟩, ⟨"charitable-endowments-act-1890", "3", ""⟩, "section 3"⟩,
  ⟨⟨"charitable-endowments-act-1890", "6", "(2)"⟩, ⟨"charitable-endowments-act-1890", "6", ""⟩, "section 6"⟩,
  ⟨⟨"charitable-endowments-act-1890", "6", "(1)"⟩, ⟨"charitable-endowments-act-1890", "4", ""⟩, "section 4"⟩,
  ⟨⟨"charitable-endowments-act-1890", "6", "(1)"⟩, ⟨"charitable-endowments-act-1890", "5", ""⟩, "section 5"⟩,
  ⟨⟨"charitable-endowments-act-1890", "6", "(2)"⟩, ⟨"charitable-endowments-act-1890", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"charitable-endowments-act-1890", "6", "(3)"⟩, ⟨"charitable-endowments-act-1890", "5", ""⟩, "section 5 or 6"⟩,
  ⟨⟨"charitable-endowments-act-1890", "6", "(3)"⟩, ⟨"charitable-endowments-act-1890", "6", ""⟩, "section 5 or 6"⟩,
  ⟨⟨"charitable-endowments-act-1890", "8", "(2)"⟩, ⟨"charitable-endowments-act-1890", "4", ""⟩, "section 4"⟩,
  ⟨⟨"charitable-endowments-act-1890", "8", "(2)"⟩, ⟨"charitable-endowments-act-1890", "5", ""⟩, "section 5"⟩,
  ⟨⟨"charitable-endowments-act-1890", "9", ""⟩, ⟨"charitable-endowments-act-1890", "2", ""⟩, "section 2"⟩,
  ⟨⟨"charitable-endowments-act-1890", "12", ""⟩, ⟨"charitable-endowments-act-1890", "12", ""⟩, "section 12 of the Charitable Endowments Act, 1890"⟩,
  ⟨⟨"charitable-endowments-act-1890", "12", ""⟩, ⟨"charitable-endowments-act-1890", "4", ""⟩, "sections 4 and 5"⟩,
  ⟨⟨"charitable-endowments-act-1890", "12", ""⟩, ⟨"charitable-endowments-act-1890", "5", ""⟩, "sections 4 and 5"⟩,
  ⟨⟨"charitable-endowments-act-1890", "12", "(1)(b)"⟩, ⟨"charitable-endowments-act-1890", "5", ""⟩, "section 5"⟩,
  ⟨⟨"charitable-endowments-act-1890", "16", ""⟩, ⟨"charitable-endowments-act-1890", "2", ""⟩, "section (2) of section 13"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.CharitableEndowmentsAct1890
