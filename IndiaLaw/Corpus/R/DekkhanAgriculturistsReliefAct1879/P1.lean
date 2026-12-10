import IndiaLaw.Corpus.R.DekkhanAgriculturistsReliefAct1879

namespace IndiaLaw.Corpus.R.DekkhanAgriculturistsReliefAct1879
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"dekkhan-agriculturists-relief-act-1879", "1", ""⟩, ⟨"dekkhan-agriculturists-relief-act-1879", "11", ""⟩, "sections 11, 56, 60 and 62"⟩,
  ⟨⟨"dekkhan-agriculturists-relief-act-1879", "1", ""⟩, ⟨"dekkhan-agriculturists-relief-act-1879", "56", ""⟩, "sections 11, 56, 60 and 62"⟩,
  ⟨⟨"dekkhan-agriculturists-relief-act-1879", "1", ""⟩, ⟨"dekkhan-agriculturists-relief-act-1879", "60", ""⟩, "sections 11, 56, 60 and 62"⟩,
  ⟨⟨"dekkhan-agriculturists-relief-act-1879", "1", ""⟩, ⟨"dekkhan-agriculturists-relief-act-1879", "62", ""⟩, "sections 11, 56, 60 and 62"⟩,
  ⟨⟨"dekkhan-agriculturists-relief-act-1879", "11", ""⟩, ⟨"dekkhan-agriculturists-relief-act-1879", "3", ""⟩, "Section 3"⟩,
  ⟨⟨"dekkhan-agriculturists-relief-act-1879", "11", ""⟩, ⟨"dekkhan-agriculturists-relief-act-1879", "22", ""⟩, "sections 22 to 25"⟩,
  ⟨⟨"dekkhan-agriculturists-relief-act-1879", "11", ""⟩, ⟨"dekkhan-agriculturists-relief-act-1879", "23", ""⟩, "sections 22 to 25"⟩,
  ⟨⟨"dekkhan-agriculturists-relief-act-1879", "11", ""⟩, ⟨"dekkhan-agriculturists-relief-act-1879", "24", ""⟩, "sections 22 to 25"⟩,
  ⟨⟨"dekkhan-agriculturists-relief-act-1879", "11", ""⟩, ⟨"dekkhan-agriculturists-relief-act-1879", "25", ""⟩, "sections 22 to 25"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DekkhanAgriculturistsReliefAct1879
