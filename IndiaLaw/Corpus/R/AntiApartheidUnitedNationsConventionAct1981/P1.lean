import IndiaLaw.Corpus.R.AntiApartheidUnitedNationsConventionAct1981

namespace IndiaLaw.Corpus.R.AntiApartheidUnitedNationsConventionAct1981
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"anti-apartheid-united-nations-convention-act-1981", "2", "(3)"⟩, ⟨"anti-apartheid-united-nations-convention-act-1981", "2", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"anti-apartheid-united-nations-convention-act-1981", "5", ""⟩, ⟨"anti-apartheid-united-nations-convention-act-1981", "3", ""⟩, "section 3"⟩,
  ⟨⟨"anti-apartheid-united-nations-convention-act-1981", "6", ""⟩, ⟨"anti-apartheid-united-nations-convention-act-1981", "3", ""⟩, "section 3"⟩,
  ⟨⟨"anti-apartheid-united-nations-convention-act-1981", "7", ""⟩, ⟨"anti-apartheid-united-nations-convention-act-1981", "3", ""⟩, "section 3"⟩,
  ⟨⟨"anti-apartheid-united-nations-convention-act-1981", "7", ""⟩, ⟨"anti-apartheid-united-nations-convention-act-1981", "2", ""⟩, "sections 2 and 3"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.AntiApartheidUnitedNationsConventionAct1981
