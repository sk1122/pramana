import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.SmugglersAndForeignExchangeManipulatorsForfeitureOfPropertyAct1976
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["(1)", "(2)", "(2)(a)", "(2)(a)(i)", "(2)(b)", "(2)(b)(i)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(e)(i)", "(2)(e)(ii)", "(2)(e)(iii)", "(2)(e)(iv)", "(2)(e)(v)", "(2)(e)(vi)", "(2)(e)(vii)", "(2)(e)(i)#2", "(2)(e)(ii)#2", "(2)(e)(iii)#2", "(2)(e)(iv)#2", "(2)(e)(v)#2", "(2)(e)(vi)#2", "(2)(a)#2", "(2)(a)(vii)"]),
    ("3", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(c)(i)", "(1)(d)", "(1)(e)", "(1)(f)", "(2)", "(3)"]),
    ("4", ["(1)", "(2)"]),
    ("5", ["(1)", "(2)"]),
    ("6", ["(1)", "(2)"]),
    ("7", ["(1)", "(2)", "(3)", "(4)"]),
    ("8", [""]),
    ("9", ["", "(a)", "(b)", "(2)", "(3)"]),
    ("10", ["", "(i)", "(ii)"]),
    ("11", [""]),
    ("12", ["(1)", "(1)(a)", "(1)(b)", "(1)(c)", "(1)(d)", "(2)", "(3)", "(4)", "(5)", "(6)", "(6A)", "(6C)", "(7)", "(8)"]),
    ("13", [""]),
    ("14", [""]),
    ("15", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("16", ["(1)", "(2)"]),
    ("17", ["", "(a)", "(b)", "(c)", "(d)", "(e)", "(f)"]),
    ("18", ["(1)", "(2)", "(3)"]),
    ("19", ["(1)", "(2)", "(3)"]),
    ("20", [""]),
    ("21", [""]),
    ("22", ["", "(a)", "(b)"]),
    ("23", [""]),
    ("24", [""]),
    ("25", ["", "(i)"]),
    ("26", ["(1)", "(2)", "(2)(a)", "(2)(aa)", "(2)(b)", "(2)(c)", "(3)"]),
    ("27", ["(1)", "(2)"])]


/-- Smugglers and Foreign Exchange Manipulators Forfeiture of Property Act, 1976: every section's subdivision paths. Source: India Code the-smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976. -/
def index : ActIndex := {
  id := "smugglers-and-foreign-exchange-manipulators-forfeiture-of-property-act-1976", title := "Smugglers and Foreign Exchange Manipulators Forfeiture of Property Act, 1976",
  sections := s1}

theorem section_count : index.sections.length = 27 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = ["9"] := by decide +kernel

end IndiaLaw.Corpus.A.SmugglersAndForeignExchangeManipulatorsForfeitureOfPropertyAct1976
