import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.HimachalPradeshAndBilaspurNewStateAct1954
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)"]),
    ("2", ["", "(a)", "(c)", "(d)", "(e)", "(f)", "(g)"]),
    ("3", [""]),
    ("4", ["", "(a)", "(a)(i)", "(b)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["", "(i)"]),
    ("7", ["", "(i)"]),
    ("8", [""]),
    ("9", ["", "(i)", "(ii)"]),
    ("10", ["(1)", "(1)(i)", "(2)"]),
    ("11", ["(1)", "(2)"]),
    ("15", [""]),
    ("16", [""]),
    ("17", [""]),
    ("18", [""]),
    ("19", [""]),
    ("20", [""]),
    ("21", [""]),
    ("22", ["(1)"]),
    ("23", [""]),
    ("25", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("26", [""]),
    ("27", [""]),
    ("28", [""]),
    ("29", [""]),
    ("30", [""]),
    ("31", [""]),
    ("32", ["", "(a)", "(a)#2", "(b)", "(c)"])]


/-- Himachal Pradesh and Bilaspur New State Act, 1954: every section's subdivision paths. Source: India Code the-himachal-pradesh-and-bilaspur-new-state-act-1954. -/
def index : ActIndex := {
  id := "himachal-pradesh-and-bilaspur-new-state-act-1954", title := "Himachal Pradesh and Bilaspur New State Act, 1954",
  sections := s1}

theorem section_count : index.sections.length = 28 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.HimachalPradeshAndBilaspurNewStateAct1954
