import IndiaLaw.Corpus.R.GeneralClausesAct1897

namespace IndiaLaw.Corpus.R.GeneralClausesAct1897
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"general-clauses-act-1897", "4", "(1)"⟩, ⟨"general-clauses-act-1897", "3", ""⟩, "section 3"⟩,
  ⟨⟨"general-clauses-act-1897", "5", "(1)"⟩, ⟨"general-clauses-act-1897", "3", ""⟩, "section 3"⟩,
  ⟨⟨"general-clauses-act-1897", "30", ""⟩, ⟨"general-clauses-act-1897", "5", ""⟩, "section 5"⟩,
  ⟨⟨"general-clauses-act-1897", "30", ""⟩, ⟨"general-clauses-act-1897", "3", "(9)"⟩, "clauses (9), (13), (25), (40), (43), (52) and (54) of section 3"⟩,
  ⟨⟨"general-clauses-act-1897", "30", ""⟩, ⟨"general-clauses-act-1897", "3", "(13)"⟩, "clauses (9), (13), (25), (40), (43), (52) and (54) of section 3"⟩,
  ⟨⟨"general-clauses-act-1897", "30", ""⟩, ⟨"general-clauses-act-1897", "3", "(25)"⟩, "clauses (9), (13), (25), (40), (43), (52) and (54) of section 3"⟩,
  ⟨⟨"general-clauses-act-1897", "30", ""⟩, ⟨"general-clauses-act-1897", "3", "(40)"⟩, "clauses (9), (13), (25), (40), (43), (52) and (54) of section 3"⟩,
  ⟨⟨"general-clauses-act-1897", "30", ""⟩, ⟨"general-clauses-act-1897", "3", "(43)"⟩, "clauses (9), (13), (25), (40), (43), (52) and (54) of section 3"⟩,
  ⟨⟨"general-clauses-act-1897", "30", ""⟩, ⟨"general-clauses-act-1897", "3", "(52)"⟩, "clauses (9), (13), (25), (40), (43), (52) and (54) of section 3"⟩,
  ⟨⟨"general-clauses-act-1897", "30", ""⟩, ⟨"general-clauses-act-1897", "3", "(54)"⟩, "clauses (9), (13), (25), (40), (43), (52) and (54) of section 3"⟩,
  ⟨⟨"general-clauses-act-1897", "30", ""⟩, ⟨"general-clauses-act-1897", "25", ""⟩, "section 25"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.GeneralClausesAct1897
