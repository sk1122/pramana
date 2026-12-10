import IndiaLaw.CorpusKernel

namespace IndiaLaw.Corpus.A.LabourLawsSimplificationOfProcedureForFurnishingReturnsAndMaintainingRegistersByCertainEstablishmentsAct1988
open IndiaLaw.Corpus

def s1 : List (String × List String) := [
    ("1", ["(1)", "(2)", "(3)"]),
    ("2", ["", "(a)", "(b)", "(b)(i)", "(b)(ii)", "(b)(iii)", "(b)(iv)", "(c)", "(d)", "(e)", "(f)"]),
    ("3", [""]),
    ("4", ["(1)", "(1)(a)", "(1)(a)(i)", "(1)(a)#2", "(2)", "(3)", "(4)", "(5)"]),
    ("5", ["", "(a)", "(b)", "(c)", "(d)"]),
    ("6", ["", "(a)"]),
    ("7", ["(1)", "(2)"]),
    ("8", ["", "(ii)", "(b)", "(c)", "(d)", "(d)(i)"])]


/-- Labour Laws Simplification of Procedure for Furnishing Returns and Maintaining Registers by Certain Establishments Act, 1988: every section's subdivision paths. Source: India Code the-labour-laws-simplification-of-procedure-for-furnishing-returns-and-maintaining-registers-by-certain-establishments-act-1988. -/
def index : ActIndex := {
  id := "labour-laws-simplification-of-procedure-for-furnishing-returns-and-maintaining-registers-by-certain-establishments-act-1988", title := "Labour Laws Simplification of Procedure for Furnishing Returns and Maintaining Registers by Certain Establishments Act, 1988",
  sections := s1}

theorem section_count : index.sections.length = 8 := by decide +kernel

/-- Exactly these sections have top-level sub-sections that skip or repeat a number (mostly sub-sections omitted
    by amendment). -/
theorem gaps : index.gaps = [] := by decide +kernel

end IndiaLaw.Corpus.A.LabourLawsSimplificationOfProcedureForFurnishingReturnsAndMaintainingRegistersByCertainEstablishmentsAct1988
