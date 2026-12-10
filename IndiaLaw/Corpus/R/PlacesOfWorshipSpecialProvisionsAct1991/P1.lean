import IndiaLaw.Corpus.R.PlacesOfWorshipSpecialProvisionsAct1991

namespace IndiaLaw.Corpus.R.PlacesOfWorshipSpecialProvisionsAct1991
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"places-of-worship-special-provisions-act-1991", "1", "(3)"⟩, ⟨"places-of-worship-special-provisions-act-1991", "3", ""⟩, "sections 3, 6 and 8"⟩,
  ⟨⟨"places-of-worship-special-provisions-act-1991", "1", "(3)"⟩, ⟨"places-of-worship-special-provisions-act-1991", "6", ""⟩, "sections 3, 6 and 8"⟩,
  ⟨⟨"places-of-worship-special-provisions-act-1991", "1", "(3)"⟩, ⟨"places-of-worship-special-provisions-act-1991", "8", ""⟩, "sections 3, 6 and 8"⟩,
  ⟨⟨"places-of-worship-special-provisions-act-1991", "4", "(2)"⟩, ⟨"places-of-worship-special-provisions-act-1991", "4", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"places-of-worship-special-provisions-act-1991", "4", "(3)"⟩, ⟨"places-of-worship-special-provisions-act-1991", "4", "(1)"⟩, "sub-section (1) and sub-section (2)"⟩,
  ⟨⟨"places-of-worship-special-provisions-act-1991", "4", "(3)"⟩, ⟨"places-of-worship-special-provisions-act-1991", "4", "(2)"⟩, "sub-section (1) and sub-section (2)"⟩,
  ⟨⟨"places-of-worship-special-provisions-act-1991", "4", "(3)(b)"⟩, ⟨"places-of-worship-special-provisions-act-1991", "4", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"places-of-worship-special-provisions-act-1991", "6", "(1)"⟩, ⟨"places-of-worship-special-provisions-act-1991", "3", ""⟩, "section 3"⟩,
  ⟨⟨"places-of-worship-special-provisions-act-1991", "6", "(2)"⟩, ⟨"places-of-worship-special-provisions-act-1991", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"places-of-worship-special-provisions-act-1991", "6", "(3)"⟩, ⟨"places-of-worship-special-provisions-act-1991", "6", "(1)"⟩, "sub-section (1)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.PlacesOfWorshipSpecialProvisionsAct1991
