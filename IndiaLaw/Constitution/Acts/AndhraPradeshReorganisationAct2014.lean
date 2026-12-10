import IndiaLaw.Constitution.Index

/-! andhra-pradesh-reorganisation-act-2014: its references to the Constitution. -/
namespace IndiaLaw.Constitution.Acts.AndhraPradeshReorganisationAct2014
open IndiaLaw.Corpus IndiaLaw.Constitution

def toConstitution : List Corpus.Ref := [
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "10", ""⟩, ⟨"coi-sch", "1", ""⟩, "the First Schedule"⟩,
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "12", ""⟩, ⟨"coi-sch", "4", ""⟩, "the Fourth Schedule"⟩,
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "18", ""⟩, ⟨"coi", "333", ""⟩, "article 333"⟩,
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "22", "(1)"⟩, ⟨"coi", "169", ""⟩, "article 169"⟩,
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "26", "(1)"⟩, ⟨"coi", "170", ""⟩, "article 170"⟩,
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "30", "(1)(a)"⟩, ⟨"coi", "214", ""⟩, "article 214"⟩,
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "83", "(2)"⟩, ⟨"coi", "315", ""⟩, "article 315"⟩,
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "95", ""⟩, ⟨"coi", "371D", ""⟩, "article 371D"⟩,
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "96", ""⟩, ⟨"coi", "168", "(1)(a)"⟩, "sub-clause (a) of clause (1) of article 168"⟩,
  ⟨⟨"andhra-pradesh-reorganisation-act-2014", "97", ""⟩, ⟨"coi", "371D", ""⟩, "article 371D"⟩]

theorem resolve : toConstitution.all (Corpus.Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Constitution.Acts.AndhraPradeshReorganisationAct2014
