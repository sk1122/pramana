import IndiaLaw.Corpus.R.EssentialCommoditiesAct1955

namespace IndiaLaw.Corpus.R.EssentialCommoditiesAct1955
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"essential-commodities-act-1955", "10A", "(2)"⟩, ⟨"essential-commodities-act-1955", "10A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(3)"⟩, ⟨"essential-commodities-act-1955", "10A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(1)"⟩, ⟨"essential-commodities-act-1955", "10A", "(2)(a)"⟩, "clause (a) of sub-section (2)"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(2)(a)(ii)"⟩, ⟨"essential-commodities-act-1955", "10A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(4)"⟩, ⟨"essential-commodities-act-1955", "10A", "(2)(a)"⟩, "clause (a) of sub-section (2)"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(4)"⟩, ⟨"essential-commodities-act-1955", "10A", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(3)"⟩, ⟨"essential-commodities-act-1955", "10A", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(3)"⟩, ⟨"general-clauses-act-1897", "6", ""⟩, "section 6 of the General Clauses Act, 1897"⟩,
  ⟨⟨"essential-commodities-act-1955", "10A", "(3)"⟩, ⟨"drugs-and-cosmetics-act-1940", "3", "(b)"⟩, "clause (b) of section 3 of the Drugs and Cosmetics Act, 1940"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.EssentialCommoditiesAct1955
