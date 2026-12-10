import IndiaLaw.Corpus.R.ProvisionsOfThePanchayatsExtensionToTheScheduledAreasAct1996

namespace IndiaLaw.Corpus.R.ProvisionsOfThePanchayatsExtensionToTheScheduledAreasAct1996
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"provisions-of-the-panchayats-extension-to-the-scheduled-areas-act-1996", "3", ""⟩, ⟨"provisions-of-the-panchayats-extension-to-the-scheduled-areas-act-1996", "4", ""⟩, "section 4"⟩,
  ⟨⟨"provisions-of-the-panchayats-extension-to-the-scheduled-areas-act-1996", "4", "(f)"⟩, ⟨"provisions-of-the-panchayats-extension-to-the-scheduled-areas-act-1996", "4", "(e)"⟩, "clause(e)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.ProvisionsOfThePanchayatsExtensionToTheScheduledAreasAct1996
