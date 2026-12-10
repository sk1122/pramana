import IndiaLaw.Corpus.R.SaarcConventionSuppressionOfTerrorismAct1993

namespace IndiaLaw.Corpus.R.SaarcConventionSuppressionOfTerrorismAct1993
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"saarc-convention-suppression-of-terrorism-act-1993", "1", "(2)"⟩, ⟨"saarc-convention-suppression-of-terrorism-act-1993", "6", ""⟩, "section 6"⟩,
  ⟨⟨"saarc-convention-suppression-of-terrorism-act-1993", "5", ""⟩, ⟨"saarc-convention-suppression-of-terrorism-act-1993", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"saarc-convention-suppression-of-terrorism-act-1993", "6", "(1)"⟩, ⟨"saarc-convention-suppression-of-terrorism-act-1993", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"saarc-convention-suppression-of-terrorism-act-1993", "6", "(2)"⟩, ⟨"saarc-convention-suppression-of-terrorism-act-1993", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"saarc-convention-suppression-of-terrorism-act-1993", "6", "(2)"⟩, ⟨"saarc-convention-suppression-of-terrorism-act-1993", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"saarc-convention-suppression-of-terrorism-act-1993", "8", "(2)"⟩, ⟨"saarc-convention-suppression-of-terrorism-act-1993", "2", ""⟩, "section 2"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.SaarcConventionSuppressionOfTerrorismAct1993
