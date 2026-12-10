import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.CinematographAct1952
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(bb)", "(c)", "(d)", "(dd)", "(ddd)", "(e)", "(f)", "(g)", "(g)(i)"]),
    ("3", ["(1)", "(2)", "(3)"]),
    ("4", ["(1)", "(2)", "(2)(i)", "(2)(i)(a)", "(2)(i)(b)", "(2)(ii)", "(2)(iii)", "(2)(iv)", "(3)"]),
    ("5", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("5A", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("5B", ["(1)", "(2)"]),
    ("5C", ["(1)", "(1)(a)"]),
    ("5DD", [""]),
    ("5E", ["(1)", "(1)(i)", "(2)", "(3)", "(4)"]),
    ("5F", ["(1)", "(2)"]),
    ("6", ["(2)", "(2)(a)", "(3)", "(4)"]),
    ("6A", [""]),
    ("6AA", [""]),
    ("6AB", ["", "(a)"]),
    ("6B", [""]),
    ("7", ["(1)", "(1)(a)", "(1)(b)", "(1)(b)(i)", "(1)(b)(ii)", "(1)(b)(iii)", "(1)(c)", "(1)(d)", "(1)(e)", "(1)(f)", "(1A)", "(1B)", "(1B)(i)", "(1B)(ii)", "(2)", "(3)", "(4)"]),
    ("7A", ["(1)", "(2)"]),
    ("7B", ["(1)", "(2)"]),
    ("7C", [""]),
    ("7D", [""]),
    ("7E", [""]),
    ("7F", [""]),
    ("8", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(ca)", "(2)(cb)", "(2)(cc)", "(2)(cd)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(l)", "(2)(m)", "(3)"]),
    ("9", [""]),
    ("10", [""]),
    ("11", [""]),
    ("12", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("13", ["(1)", "(2)", "(3)"]),
    ("14", [""]),
    ("15", ["(1)", "(2)"]),
    ("16", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(2)"]),
    ("17", [""]),
    ("18", [""])]


/-- Cinematograph Act, 1952: every section's subdivision paths. Source: India Code the-cinematograph-act-1952. -/
def index : ActIndex := {
  id := "cinematograph-act-1952", title := "Cinematograph Act, 1952",
  sections := s1}

theorem section_count : index.sections.length = 34 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["1", "6"] := by decide +kernel

end IndiaLaw.Corpus.A.CinematographAct1952
