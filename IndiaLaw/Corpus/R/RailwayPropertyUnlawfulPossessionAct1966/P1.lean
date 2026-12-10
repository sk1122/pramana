import IndiaLaw.Corpus.R.RailwayPropertyUnlawfulPossessionAct1966

namespace IndiaLaw.Corpus.R.RailwayPropertyUnlawfulPossessionAct1966
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"railway-property-unlawful-possession-act-1966", "2", "(a)"⟩, ⟨"railway-protection-force-act-1957", "3", ""⟩, "section 3 of the Railway Protection Force Act, 1957"⟩,
  ⟨⟨"railway-property-unlawful-possession-act-1966", "2", "(e)"⟩, ⟨"railway-protection-force-act-1957", "4", ""⟩, "section 4 of the Railway Protection Force Act, 1957"⟩,
  ⟨⟨"railway-property-unlawful-possession-act-1966", "8", "(1)"⟩, ⟨"railway-property-unlawful-possession-act-1966", "7", ""⟩, "section 7"⟩,
  ⟨⟨"railway-property-unlawful-possession-act-1966", "10", "(2)"⟩, ⟨"railway-property-unlawful-possession-act-1966", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"railway-property-unlawful-possession-act-1966", "16", "(3)"⟩, ⟨"railway-property-unlawful-possession-act-1966", "16", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"railway-property-unlawful-possession-act-1966", "16", "(3)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.RailwayPropertyUnlawfulPossessionAct1966
