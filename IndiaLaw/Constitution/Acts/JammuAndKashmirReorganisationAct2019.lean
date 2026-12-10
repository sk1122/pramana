import IndiaLaw.Constitution.Index

/-! jammu-and-kashmir-reorganisation-act-2019: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.JammuAndKashmirReorganisationAct2019
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "6", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "8", ""⟩, ⟨"coi-sch", "4", ""⟩, "the Fourth Schedule"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "14", "(1)"⟩, ⟨"coi", "239", ""⟩, "article 239"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "14", "(8)"⟩, ⟨"coi", "334", ""⟩, "article 334"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "14", "(11)"⟩, ⟨"coi", "324", ""⟩, "articles 324 to 327 and 329"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "14", "(11)"⟩, ⟨"coi", "325", ""⟩, "articles 324 to 327 and 329"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "14", "(11)"⟩, ⟨"coi", "326", ""⟩, "articles 324 to 327 and 329"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "14", "(11)"⟩, ⟨"coi", "327", ""⟩, "articles 324 to 327 and 329"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "14", "(11)"⟩, ⟨"coi", "329", ""⟩, "articles 324 to 327 and 329"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "28", ""⟩, ⟨"coi-sch", "10", ""⟩, "the Tenth Schedule"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "32", "(1)"⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "35", ""⟩, ⟨"coi-sch", "7", ""⟩, "the Seventh Schedule"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "58", "(2)"⟩, ⟨"coi", "240", ""⟩, "article 240"⟩,
  ⟨⟨"jammu-and-kashmir-reorganisation-act-2019", "59", "(c)"⟩, ⟨"coi", "324", ""⟩, "article 324"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.JammuAndKashmirReorganisationAct2019
