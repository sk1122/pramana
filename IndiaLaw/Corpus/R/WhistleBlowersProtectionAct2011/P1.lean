import IndiaLaw.Corpus.R.WhistleBlowersProtectionAct2011

namespace IndiaLaw.Corpus.R.WhistleBlowersProtectionAct2011
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(a)"⟩, ⟨"central-vigilance-commission-act-2003", "3", "(1)"⟩, "sub-section (1) of section 3 of the Central Vigilance Commission Act, 2003"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(h)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(c)"⟩, "clause (c)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(h)"⟩, ⟨"prevention-of-corruption-act-1988", "2", ""⟩, "section 2 of the Prevention of Corruption Act, 1988"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(4)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(7)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(3)"⟩, "sub-section (3)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(7)(v)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(7)(i)"⟩, "clauses (i) to (iv)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(7)(v)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(7)(ii)"⟩, "clauses (i) to (iv)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(7)(v)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(7)(iii)"⟩, "clauses (i) to (iv)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(7)(v)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(7)(iv)"⟩, "clauses (i) to (iv)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(8)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(7)"⟩, "sub-section (7)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(1)(b)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(a)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(1)(b)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(1)(b)"⟩, "clause (a) or clause (b)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(2)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(1)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(3)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(4)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(2)"⟩, "sub-section (2)"⟩,
  ⟨⟨"whistle-blowers-protection-act-2011", "2", "(5)"⟩, ⟨"whistle-blowers-protection-act-2011", "2", "(2)"⟩, "sub-section (2)"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.WhistleBlowersProtectionAct2011
