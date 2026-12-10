import IndiaLaw.Corpus.R.RailwayProtectionForceAct1957

namespace IndiaLaw.Corpus.R.RailwayProtectionForceAct1957
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"railway-protection-force-act-1957", "2", "(1)(a)"⟩, ⟨"railway-protection-force-act-1957", "3", ""⟩, "section 3"⟩,
  ⟨⟨"railway-protection-force-act-1957", "2", "(1)(b)"⟩, ⟨"railway-protection-force-act-1957", "4", "(1)"⟩, "sub-section (1) of section 4"⟩,
  ⟨⟨"railway-protection-force-act-1957", "2", "(1)(f)"⟩, ⟨"railway-protection-force-act-1957", "4", ""⟩, "section 4"⟩,
  ⟨⟨"railway-protection-force-act-1957", "8", "(2)"⟩, ⟨"railway-protection-force-act-1957", "8", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"railway-protection-force-act-1957", "9", "(2)"⟩, ⟨"railway-protection-force-act-1957", "9", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"railway-protection-force-act-1957", "9", "(3)"⟩, ⟨"railway-protection-force-act-1957", "9", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"railway-protection-force-act-1957", "13", "(1)"⟩, ⟨"railway-protection-force-act-1957", "12", ""⟩, "section 12"⟩,
  ⟨⟨"railway-protection-force-act-1957", "16A", "(2)"⟩, ⟨"railway-protection-force-act-1957", "16A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"railway-protection-force-act-1957", "17", "(1)"⟩, ⟨"railway-protection-force-act-1957", "9", ""⟩, "section 9"⟩,
  ⟨⟨"railway-protection-force-act-1957", "28", "(a)"⟩, ⟨"railway-protection-force-act-1957", "7", ""⟩, "section 7"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.RailwayProtectionForceAct1957
