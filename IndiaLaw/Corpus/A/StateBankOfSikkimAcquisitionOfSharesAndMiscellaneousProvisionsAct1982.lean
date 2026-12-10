import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.StateBankOfSikkimAcquisitionOfSharesAndMiscellaneousProvisionsAct1982
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)"]),
    ("3", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(b)"]),
    ("4", [""]),
    ("5", ["(1)", "(2)", "(3)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["(1)"]),
    ("9", ["(1)", "(2)"]),
    ("10", ["(1)", "(2)", "(3)"]),
    ("11", ["(1)", "(1)(a)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("12", [""]),
    ("13", ["(1)", "(2)"]),
    ("14", ["", "(a)"]),
    ("15", ["(1)", "(2)", "(2)(a)"]),
    ("16", ["(1)", "(2)"]),
    ("17", ["(1)", "(2)"]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""])]


/-- State Bank of Sikkim Acquisition of Shares and Miscellaneous Provisions Act, 1982: every section's subdivision paths. Source: India Code the-state-bank-of-sikkim-acquisition-of-shares-and-miscellaneous-provisions-act-1982. -/
def index : ActIndex := {
  id := "state-bank-of-sikkim-acquisition-of-shares-and-miscellaneous-provisions-act-1982", title := "State Bank of Sikkim Acquisition of Shares and Miscellaneous Provisions Act, 1982",
  sections := s1}

theorem section_count : index.sections.length = 20 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.StateBankOfSikkimAcquisitionOfSharesAndMiscellaneousProvisionsAct1982
