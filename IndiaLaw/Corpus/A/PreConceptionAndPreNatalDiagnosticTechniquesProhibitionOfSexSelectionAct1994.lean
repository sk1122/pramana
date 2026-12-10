import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.PreConceptionAndPreNatalDiagnosticTechniquesProhibitionOfSexSelectionAct1994
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(ba)", "(bb)", "(bc)", "(c)", "(d)", "(e)", "(f)", "(g)", "(g)(i)", "(h)", "(i)", "(j)", "(k)", "(l)", "(m)", "(n)", "(o)", "(p)", "(q)", "(r)"]),
    ("3", [""]),
    ("3A", [""]),
    ("3B", [""]),
    ("4", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)", "(i)#2", "(ii)#2", "(iii)#2", "(iv)#2", "(v)#2"]),
    ("5", ["(1)", "(1)(a)", "(1)(b)", "(2)"]),
    ("6", ["", "(a)", "(b)", "(c)"]),
    ("7", ["(1)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(e)(i)", "(2)(e)(ii)", "(2)(e)(iv)", "(2)(f)", "(2)(g)", "(2)(h)"]),
    ("8", ["(1)", "(1)(a)", "(2)", "(3)", "(4)"]),
    ("9", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("10", ["", "(a)"]),
    ("11", ["(1)", "(2)"]),
    ("12", ["(1)", "(2)"]),
    ("13", [""]),
    ("14", ["", "(a)"]),
    ("15", [""]),
    ("16", ["", "(i)", "(ii)", "(iii)", "(iv)", "(v)", "(vi)"]),
    ("16A", ["(1)", "(1)(i)", "(1)(ii)", "(1)(iii)", "(1)(iv)", "(2)", "(2)(a)", "(2)(b)", "(2)(c)", "(2)(d)", "(2)(e)", "(2)(f)", "(2)(f)(i)", "(2)(f)(ii)", "(2)(f)(iii)", "(2)(f)(iv)", "(2)(f)(v)", "(2)(g)", "(3)", "(4)", "(5)", "(6)", "(7)", "(8)", "(9)", "(10)"]),
    ("17", ["(1)", "(2)", "(3)", "(3)(a)", "(3)(a)(i)", "(3)(a)(ii)", "(4)", "(4)(a)", "(4)(b)", "(4)(c)", "(4)(e)", "(4)(f)", "(4)(g)", "(4)(h)", "(4)(i)", "(5)", "(6)", "(6)(a)", "(6)(b)", "(6)(c)", "(6)(d)", "(7)", "(8)", "(9)"]),
    ("17A", ["", "(a)", "(b)", "(c)"]),
    ("18", ["(1)", "(2)", "(3)", "(4)", "(5)"]),
    ("19", ["(1)", "(2)", "(3)", "(4)"]),
    ("20", ["(1)", "(2)", "(3)"]),
    ("21", ["", "(i)"]),
    ("22", ["(1)", "(2)", "(3)"]),
    ("23", ["(1)", "(2)", "(3)", "(4)"]),
    ("24", [""]),
    ("25", [""]),
    ("26", ["(1)", "(2)", "(2)(a)"]),
    ("27", [""]),
    ("28", ["(1)", "(1)(a)", "(2)", "(3)"]),
    ("29", ["(1)", "(2)"]),
    ("30", ["(1)", "(2)"]),
    ("31", [""]),
    ("31A", ["(1)", "(2)"]),
    ("32", ["(1)", "(2)", "(2)(i)", "(2)(ia)", "(2)(ia)(ii)", "(2)(ia)(iii)", "(2)(ia)(iv)", "(2)(iva)", "(2)(ivb)", "(2)(ivc)", "(2)(ivc)(v)", "(2)(ivc)(vi)", "(2)(ivc)(vii)", "(2)(ivc)(viii)", "(2)(ivc)(ix)", "(2)(ivc)(x)", "(2)(ivc)(xi)", "(2)(ivc)(xii)", "(2)(ivc)(xiii)", "(2)(ivc)(xiv)"]),
    ("33", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("34", ["", "(i)", "(ii)", "(iii)", "(iv)"])]


/-- Pre Conception and Pre Natal Diagnostic Techniques Prohibition of Sex Selection Act, 1994: every section's subdivision paths. Source: India Code the-pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994. -/
def index : ActIndex := {
  id := "pre-conception-and-pre-natal-diagnostic-techniques-prohibition-of-sex-selection-act-1994", title := "Pre Conception and Pre Natal Diagnostic Techniques Prohibition of Sex Selection Act, 1994",
  sections := s1}

theorem section_count : index.sections.length = 39 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.PreConceptionAndPreNatalDiagnosticTechniquesProhibitionOfSexSelectionAct1994
