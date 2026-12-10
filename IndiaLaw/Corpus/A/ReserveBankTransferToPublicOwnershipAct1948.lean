import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.ReserveBankTransferToPublicOwnershipAct1948
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)"]),
    ("3", ["(1)", "(1)(a)", "(2)", "(2)(a)", "(2)(b)"]),
    ("4", [""]),
    ("5", [""]),
    ("6", ["(1)", "(2)", "(2)(a)", "(3)"]),
    ("7", [""])]


/-- Reserve Bank Transfer to Public Ownership Act, 1948: every section's subdivision paths. Source: India Code the-reserve-bank-transfer-to-public-ownership-act-1948. -/
def index : ActIndex := {
  id := "reserve-bank-transfer-to-public-ownership-act-1948", title := "Reserve Bank Transfer to Public Ownership Act, 1948",
  sections := s1}

theorem section_count : index.sections.length = 7 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.ReserveBankTransferToPublicOwnershipAct1948
