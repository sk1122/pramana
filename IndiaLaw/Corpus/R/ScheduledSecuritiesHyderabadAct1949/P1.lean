import IndiaLaw.Corpus.R.ScheduledSecuritiesHyderabadAct1949

namespace IndiaLaw.Corpus.R.ScheduledSecuritiesHyderabadAct1949
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"scheduled-securities-hyderabad-act-1949", "2", "(ii)"⟩, ⟨"scheduled-securities-hyderabad-act-1949", "4", ""⟩, "section 4"⟩,
  ⟨⟨"scheduled-securities-hyderabad-act-1949", "4", "(2)"⟩, ⟨"scheduled-securities-hyderabad-act-1949", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"scheduled-securities-hyderabad-act-1949", "7", "(2)"⟩, ⟨"scheduled-securities-hyderabad-act-1949", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ScheduledSecuritiesHyderabadAct1949
