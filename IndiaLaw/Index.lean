import IndiaLaw.Bns.Index
import IndiaLaw.Bnss.Index
import IndiaLaw.Bsa.Index

namespace IndiaLaw

/-- Every modelled Act. A reference can only be proved against Acts listed here. -/
def index : Index := [IndiaLaw.Bns.index, IndiaLaw.Bnss.index, IndiaLaw.Bsa.index]

end IndiaLaw
