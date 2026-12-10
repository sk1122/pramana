import IndiaLaw.Bsa.Index
import IndiaLaw.Bsa.Text.ChI
import IndiaLaw.Bsa.Text.ChII
import IndiaLaw.Bsa.Text.ChIII
import IndiaLaw.Bsa.Text.ChIV
import IndiaLaw.Bsa.Text.ChV
import IndiaLaw.Bsa.Text.ChVI
import IndiaLaw.Bsa.Text.ChVII
import IndiaLaw.Bsa.Text.ChVIII
import IndiaLaw.Bsa.Text.ChIX
import IndiaLaw.Bsa.Text.ChX
import IndiaLaw.Bsa.Text.ChXI
import IndiaLaw.Bsa.Text.ChXII
import IndiaLaw.Bsa.Refs.ChII
import IndiaLaw.Bsa.Refs.ChIII
import IndiaLaw.Bsa.Refs.ChV
import IndiaLaw.Bsa.Refs.ChVI
import IndiaLaw.Bsa.Refs.ChVII
import IndiaLaw.Bsa.Refs.ChIX
import IndiaLaw.Bsa.Refs.ChX

namespace IndiaLaw.Bsa
open IndiaLaw

/-- Sections run 1 to 170 in order. -/
theorem numbered : index.numbered = true := by decide +kernel

theorem section_count : index.sections.length = 170 := by decide +kernel

/-- In every section the top-level sub-sections (or definitions) run (1), (2), ... with none skipped or repeated. -/
theorem subsections_unbroken : index.subsectionsUnbroken = true := by decide +kernel

end IndiaLaw.Bsa
