import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.DrugsAndMagicRemediesObjectionableAdvertisementAct1954
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)", "(b)(iii)", "(b)(iv)", "(c)", "(cc)", "(cc)(i)", "(d)", "(d)(i)"]),
    ("3", ["", "(a)", "(a)(i)"]),
    ("4", ["", "(a)"]),
    ("5", [""]),
    ("6", [""]),
    ("7", ["", "(a)", "(b)"]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)", "(3)"]),
    ("9", ["(1)", "(2)", "(2)(a)"]),
    ("9A", [""]),
    ("10", [""]),
    ("10A", [""]),
    ("11", [""]),
    ("12", [""]),
    ("13", [""]),
    ("14", ["", "(a)"]),
    ("15", [""]),
    ("16", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)"])]


/-- Drugs and Magic Remedies Objectionable Advertisement Act, 1954: every section's subdivision paths. Source: India Code the-drugs-and-magic-remedies-objectionable-advertisement-act-1954. -/
def index : ActIndex := {
  id := "drugs-and-magic-remedies-objectionable-advertisement-act-1954", title := "Drugs and Magic Remedies Objectionable Advertisement Act, 1954",
  sections := s1}

theorem section_count : index.sections.length = 18 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.DrugsAndMagicRemediesObjectionableAdvertisementAct1954
