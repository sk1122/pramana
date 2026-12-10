import IndiaLaw.Corpus.R.ChandigarhDisturbedAreasAct1983

namespace IndiaLaw.Corpus.R.ChandigarhDisturbedAreasAct1983
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"chandigarh-disturbed-areas-act-1983", "2", "(b)"⟩, ⟨"chandigarh-disturbed-areas-act-1983", "3", ""⟩, "section 3"⟩,
  ⟨⟨"chandigarh-disturbed-areas-act-1983", "6", ""⟩, ⟨"chandigarh-disturbed-areas-act-1983", "4", ""⟩, "sections 4 and 5"⟩,
  ⟨⟨"chandigarh-disturbed-areas-act-1983", "6", ""⟩, ⟨"chandigarh-disturbed-areas-act-1983", "5", ""⟩, "sections 4 and 5"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ChandigarhDisturbedAreasAct1983
