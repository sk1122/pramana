import IndiaLaw.Corpus.R.HinduAdoptionsAndMaintenanceAct1956

namespace IndiaLaw.Corpus.R.HinduAdoptionsAndMaintenanceAct1956
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(2)"⟩, ⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(5)"⟩, ⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(4)"⟩, "sub-section (4)"⟩,
  ⟨⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(4)"⟩, ⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(2)"⟩, ⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(1)"⟩, ⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(4)"⟩, ⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(2)"⟩, "sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(4)"⟩, ⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(3)"⟩, "sub-section (2) or sub-section (3)"⟩,
  ⟨⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(1)"⟩, ⟨"hindu-adoptions-and-maintenance-act-1956", "6", "(3)"⟩, "sub-section (2) or sub-section (3)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.HinduAdoptionsAndMaintenanceAct1956
