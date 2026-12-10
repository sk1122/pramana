import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", [""]),
    ("2", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)", "(g)", "(h)", "(i)", "(j)"]),
    ("3", [""]),
    ("3A", [""]),
    ("4", ["(2)", "(3)", "(4)", "(5)"]),
    ("7", ["(1)", "(1)(a)", "(1A)", "(1A)(a)", "(1A)(b)", "(1B)", "(1B)(a)", "(1B)(b)", "(1B)(c)", "(1C)", "(2)", "(3)"]),
    ("7A", ["(1)", "(2)", "(3)"]),
    ("8", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("8A", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(3)", "(3)(a)", "(3)(b)", "(4)", "(5)", "(5)(a)", "(5)(b)", "(5)(c)", "(5)(d)", "(5)(e)", "(6)", "(7)"]),
    ("9", ["(1)", "(1)(a)", "(1)(aa)"]),
    ("13", ["(3)"]),
    ("13A", ["(1)", "(2)"]),
    ("13AA", ["(1)", "(2)", "(3)", "(4)"]),
    ("13B", ["(1)", "(2)"]),
    ("13C", ["(1)", "(2)"]),
    ("13CC", [""]),
    ("13D", ["(1)", "(2)"]),
    ("14", ["", "(a)", "(b)"]),
    ("15", [""]),
    ("16", ["(1)", "(1)(a)", "(2)"]),
    ("17", [""]),
    ("18", [""]),
    ("19", ["", "(a)"]),
    ("20", ["(1)", "(1A)", "(1B)", "(2)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(8)(a)"]),
    ("20A", ["(1)", "(1)(a)", "(1)(b)", "(2)", "(3)"]),
    ("21", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(3)"]),
    ("22", ["", "(a)"]),
    ("23", ["(1)", "(2)", "(3)", "(4)", "(5)", "(6)"]),
    ("24", ["", "(a)"]),
    ("25", [""]),
    ("25A", [""]),
    ("26", [""]),
    ("27", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(3)", "(3)(a)", "(4)", "(5)", "(6)"]),
    ("27A", ["(1)"]),
    ("27E", [""]),
    ("27F", [""]),
    ("27G", [""]),
    ("27H", [""]),
    ("27J", [""]),
    ("28", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(b)", "(2)(c)", "(2)(e)", "(2)(f)", "(2)(g)", "(2)(h)", "(2)(hh)", "(2)(hhh)", "(2)(hhha)", "(2)(hhhb)", "(2)(hhhb)(i)", "(3)"]),
    ("29", [""]),
    ("30", ["", "(a)", "(a)#2"]),
    ("32", ["(1)", "(2)", "(3)"])]


/-- Representation of the People Act, 1950: every section's subdivision paths. Source: India Code the-representation-of-the-people-act-1950. -/
def index : ActIndex := {
  id := "representation-of-the-people-act-1950", title := "Representation of the People Act, 1950",
  sections := s1}

theorem section_count : index.sections.length = 43 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["4", "13"] := by decide +kernel

end IndiaLaw.Corpus.A.RepresentationOfThePeopleAct1950
