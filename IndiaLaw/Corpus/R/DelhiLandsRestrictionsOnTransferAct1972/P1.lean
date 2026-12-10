import IndiaLaw.Corpus.R.DelhiLandsRestrictionsOnTransferAct1972

namespace IndiaLaw.Corpus.R.DelhiLandsRestrictionsOnTransferAct1972
open IndiaLaw.Corpus

def ok1 : List Ref := [
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "5", "(1)"⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "4", ""⟩, "section 4"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "5", "(2)"⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "5", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "6", "(1)"⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "5", ""⟩, "section 5"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "6", "(2)"⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "6", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "7", ""⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "5", ""⟩, "section 5"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "7", ""⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "6", ""⟩, "section 6"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "7", ""⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "3", ""⟩, "section 3"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "8", ""⟩, ⟨"registration-act-1908", "17", "(1)(e)"⟩, "clause (e) of sub-section (1) of section 17 of the Registration Act, 1908"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "8", ""⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "4", ""⟩, "section 4"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "9", ""⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "3", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "9", ""⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "4", ""⟩, "section 3 or section 4"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "10", "(2)"⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "10", "(1)"⟩, "sub-section (1)"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "11", "(2)(a)"⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "5", "(1)"⟩, "sub-section (1) of section 5"⟩,
  ⟨⟨"delhi-lands-restrictions-on-transfer-act-1972", "11", "(2)(b)"⟩, ⟨"delhi-lands-restrictions-on-transfer-act-1972", "6", "(1)"⟩, "sub-section (1) of section 6"⟩]

theorem ok1_resolve : ok1.all (Ref.resolves ix) = true := by decide +kernel

end IndiaLaw.Corpus.R.DelhiLandsRestrictionsOnTransferAct1972
