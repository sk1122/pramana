import IndiaLaw.CorpusKernel
import IndiaLaw.Corpus.A.Bns
import IndiaLaw.Corpus.A.Bnss
import IndiaLaw.Corpus.A.CoinageAct2011
import IndiaLaw.Corpus.A.CompaniesAct2013
import IndiaLaw.Corpus.A.DowryProhibitionAct1961
import IndiaLaw.Corpus.A.GeneralClausesAct1897
import IndiaLaw.Corpus.A.InformationTechnologyAct2000

namespace IndiaLaw.Corpus.R.Bns
open IndiaLaw.Corpus

/-- The Acts this Act's references point into. -/
def ix : Index := [IndiaLaw.Corpus.A.Bns.index, IndiaLaw.Corpus.A.Bnss.index, IndiaLaw.Corpus.A.CoinageAct2011.index, IndiaLaw.Corpus.A.CompaniesAct2013.index, IndiaLaw.Corpus.A.DowryProhibitionAct1961.index, IndiaLaw.Corpus.A.GeneralClausesAct1897.index, IndiaLaw.Corpus.A.InformationTechnologyAct2000.index]


end IndiaLaw.Corpus.R.Bns
