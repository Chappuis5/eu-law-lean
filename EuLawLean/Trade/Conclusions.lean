import EuLawLean.Trade.Conclusion

/-!
# Council regulations concluding agreements, 1973 to 1993

Thirty-nine three-article Council regulations that approve or conclude an agreement, protocol or
exchange of letters on behalf of the Community. Each has the same shape, modelled with
`EuLaw.Trade.Conclusion.Regulation`:

* Art. 1: the instrument approved or concluded on behalf of the Community.
* Art. 2: the Council President's role, either a duty to give the notification that the
  Community's procedures are complete, or an authorisation to designate the person empowered to
  sign so as to bind the Community (both, for Regulation 3329/93).
* Art. 3: entry into force of the regulation on the day or the third day following publication.

Publication dates are the Official Journal dates in CELLAR's metadata; the entry-into-force dates
computed here match CELLAR's. The attached international instruments, and their own entry into
force, are outside the model.
-/

namespace EuLaw.Trade.Conclusions

open EuLaw.Time EuLaw.Institutions.OfficialJournal EuLaw.Trade.Conclusion

/-- Art. 1 of each regulation: the kind of instrument approved. -/
inductive Instrument where
  | agreement | protocol | exchangeOfLetters
  deriving DecidableEq, Repr

/-- Art. 2 of each regulation: what the Council President does on behalf of the Community. -/
inductive Action where
  /-- Notify the other party that the Community's procedures are complete. -/
  | notifyCompletion
  /-- Designate the person empowered to sign the instrument so as to bind the Community. -/
  | designateSignatory
  /-- Both. -/
  | notifyAndDesignate
  deriving DecidableEq, Repr

/-! ## Council Regulation (EEC) No 681/73 (31973R0681), Israel: protocol consequent on accession

OJ publication 13 March 1973; text 31973R0681, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31973R0681. -/

namespace Reg1973_681

/-- Art. 1: approval of the Israel: protocol consequent on accession on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1973, 3, 13⟩
  commencement := some (.nthDayFollowing 3)
  approved := .protocol
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 16 March 1973. -/
theorem effective_eq : regulation.effective = ⟨1973, 3, 16⟩ := by decide

end Reg1973_681

/-! ## Council Regulation (EEC) No 2682/73 (31973R2682), Turkey: interim agreement consequent on accession

OJ publication 3 October 1973; text 31973R2682, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31973R2682. -/

namespace Reg1973_2682

/-- Art. 1: approval of the Turkey: interim agreement consequent on accession on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1973, 10, 3⟩
  commencement := some (.nthDayFollowing 3)
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 6 October 1973. -/
theorem effective_eq : regulation.effective = ⟨1973, 10, 6⟩ := by decide

end Reg1973_2682

/-! ## Council Regulation (EEC) No 153/74 (31974R0153), Lebanon: protocol consequent on accession

OJ publication 22 January 1974; text 31974R0153, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31974R0153. -/

namespace Reg1974_153

/-- Art. 1: approval of the Lebanon: protocol consequent on accession on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1974, 1, 22⟩
  commencement := some (.nthDayFollowing 3)
  approved := .protocol
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 25 January 1974. -/
theorem effective_eq : regulation.effective = ⟨1974, 1, 25⟩ := by decide

end Reg1974_153

/-! ## Council Regulation (EEC) No 939/76 (31976R0939), Malta: protocol consequent on accession and financial protocol

OJ publication 28 April 1976; text 31976R0939, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31976R0939. -/

namespace Reg1976_939

/-- Art. 1: approval of the Malta: protocol consequent on accession and financial protocol on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1976, 4, 28⟩
  commencement := some (.nthDayFollowing 3)
  approved := .protocol
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 1 May 1976. -/
theorem effective_eq : regulation.effective = ⟨1976, 5, 1⟩ := by decide

end Reg1976_939

/-! ## Council Regulation (EEC) No 1512/76 (31976R1512), Tunisia: bran and sharps

OJ publication 28 June 1976; text 31976R1512, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31976R1512. -/

namespace Reg1976_1512

/-- Art. 1: approval of the Tunisia: bran and sharps on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1976, 6, 28⟩
  commencement := some .dayFollowing
  approved := .exchangeOfLetters
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 29 June 1976. -/
theorem effective_eq : regulation.effective = ⟨1976, 6, 29⟩ := by decide

end Reg1976_1512

/-! ## Council Regulation (EEC) No 1518/76 (31976R1518), Algeria: bran and sharps

OJ publication 28 June 1976; text 31976R1518, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31976R1518. -/

namespace Reg1976_1518

/-- Art. 1: approval of the Algeria: bran and sharps on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1976, 6, 28⟩
  commencement := some .dayFollowing
  approved := .exchangeOfLetters
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 29 June 1976. -/
theorem effective_eq : regulation.effective = ⟨1976, 6, 29⟩ := by decide

end Reg1976_1518

/-! ## Council Regulation (EEC) No 1525/76 (31976R1525), Morocco: bran and sharps

OJ publication 28 June 1976; text 31976R1525, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31976R1525. -/

namespace Reg1976_1525

/-- Art. 1: approval of the Morocco: bran and sharps on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1976, 6, 28⟩
  commencement := some .dayFollowing
  approved := .exchangeOfLetters
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 29 June 1976. -/
theorem effective_eq : regulation.effective = ⟨1976, 6, 29⟩ := by decide

end Reg1976_1525

/-! ## Council Regulation (EEC) No 2300/76 (31976R2300), Canada: framework agreement for commercial and economic cooperation

OJ publication 24 September 1976; text 31976R2300, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31976R2300. -/

namespace Reg1976_2300

/-- Art. 1: approval of the Canada: framework agreement for commercial and economic cooperation on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1976, 9, 24⟩
  commencement := some .dayFollowing
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 25 September 1976. -/
theorem effective_eq : regulation.effective = ⟨1976, 9, 25⟩ := by decide

end Reg1976_2300

/-! ## Council Regulation (EEC) No 150/77 (31977R0150), Israel: tomato concentrates

OJ publication 27 January 1977; text 31977R0150, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31977R0150. -/

namespace Reg1977_150

/-- Art. 1: approval of the Israel: tomato concentrates on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1977, 1, 27⟩
  commencement := some .dayFollowing
  approved := .exchangeOfLetters
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 28 January 1977. -/
theorem effective_eq : regulation.effective = ⟨1977, 1, 28⟩ := by decide

end Reg1977_150

/-! ## Council Regulation (EEC) No 482/77 (31977R0482), Morocco: wine with designation of origin

OJ publication 11 March 1977; text 31977R0482, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31977R0482. -/

namespace Reg1977_482

/-- Art. 1: approval of the Morocco: wine with designation of origin on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1977, 3, 11⟩
  commencement := some .dayFollowing
  approved := .exchangeOfLetters
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 12 March 1977. -/
theorem effective_eq : regulation.effective = ⟨1977, 3, 12⟩ := by decide

end Reg1977_482

/-! ## Council Regulation (EEC) No 1177/77 (31977R1177), Switzerland and Austria: extension of Community transit

OJ publication 9 June 1977; text 31977R1177, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31977R1177. -/

namespace Reg1977_1177

/-- Art. 1: approval of the Switzerland and Austria: extension of Community transit on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1977, 6, 9⟩
  commencement := some (.nthDayFollowing 3)
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 12 June 1977. -/
theorem effective_eq : regulation.effective = ⟨1977, 6, 12⟩ := by decide

end Reg1977_1177

/-! ## Council Regulation (EEC) No 2042/77 (31977R2042), Austria: certain cheeses under GATT Art. XXVIII

OJ publication 16 September 1977; text 31977R2042, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31977R2042. -/

namespace Reg1977_2042

/-- Art. 1: approval of the Austria: certain cheeses under GATT Art. XXVIII on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1977, 9, 16⟩
  commencement := some .dayFollowing
  approved := .agreement
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 17 September 1977. -/
theorem effective_eq : regulation.effective = ⟨1977, 9, 17⟩ := by decide

end Reg1977_2042

/-! ## Council Regulation (EEC) No 2610/77 (31977R2610), Malta: additional protocol

OJ publication 29 November 1977; text 31977R2610, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31977R2610. -/

namespace Reg1977_2610

/-- Art. 1: approval of the Malta: additional protocol on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1977, 11, 29⟩
  commencement := some .dayFollowing
  approved := .protocol
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 30 November 1977. -/
theorem effective_eq : regulation.effective = ⟨1977, 11, 30⟩ := by decide

end Reg1977_2610

/-! ## Council Regulation (EEC) No 3026/77 (31977R3026), Turkey: supplementary protocol consequent on accession

OJ publication 31 December 1977; text 31977R3026, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31977R3026. -/

namespace Reg1977_3026

/-- Art. 1: approval of the Turkey: supplementary protocol consequent on accession on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1977, 12, 31⟩
  commencement := some (.nthDayFollowing 3)
  approved := .protocol
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 3 January 1978. -/
theorem effective_eq : regulation.effective = ⟨1978, 1, 3⟩ := by decide

end Reg1977_3026

/-! ## Council Regulation (EEC) No 2210/78 (31978R2210), Algeria: cooperation agreement

OJ publication 27 September 1978; text 31978R2210, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31978R2210. -/

namespace Reg1978_2210

/-- Art. 1: approval of the Algeria: cooperation agreement on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1978, 9, 27⟩
  commencement := some .dayFollowing
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 28 September 1978. -/
theorem effective_eq : regulation.effective = ⟨1978, 9, 28⟩ := by decide

end Reg1978_2210

/-! ## Council Regulation (EEC) No 2211/78 (31978R2211), Morocco: cooperation agreement

OJ publication 27 September 1978; text 31978R2211, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31978R2211. -/

namespace Reg1978_2211

/-- Art. 1: approval of the Morocco: cooperation agreement on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1978, 9, 27⟩
  commencement := some .dayFollowing
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 28 September 1978. -/
theorem effective_eq : regulation.effective = ⟨1978, 9, 28⟩ := by decide

end Reg1978_2211

/-! ## Council Regulation (EEC) No 2213/78 (31978R2213), Egypt: cooperation agreement

OJ publication 27 September 1978; text 31978R2213, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31978R2213. -/

namespace Reg1978_2213

/-- Art. 1: approval of the Egypt: cooperation agreement on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1978, 9, 27⟩
  commencement := some .dayFollowing
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 28 September 1978. -/
theorem effective_eq : regulation.effective = ⟨1978, 9, 28⟩ := by decide

end Reg1978_2213

/-! ## Council Regulation (EEC) No 2214/78 (31978R2214), Lebanon: cooperation agreement

OJ publication 27 September 1978; text 31978R2214, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31978R2214. -/

namespace Reg1978_2214

/-- Art. 1: approval of the Lebanon: cooperation agreement on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1978, 9, 27⟩
  commencement := some .dayFollowing
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 28 September 1978. -/
theorem effective_eq : regulation.effective = ⟨1978, 9, 28⟩ := by decide

end Reg1978_2214

/-! ## Council Regulation (EEC) No 2215/78 (31978R2215), Jordan: cooperation agreement

OJ publication 27 September 1978; text 31978R2215, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31978R2215. -/

namespace Reg1978_2215

/-- Art. 1: approval of the Jordan: cooperation agreement on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1978, 9, 27⟩
  commencement := some .dayFollowing
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 28 September 1978. -/
theorem effective_eq : regulation.effective = ⟨1978, 9, 28⟩ := by decide

end Reg1978_2215

/-! ## Council Regulation (EEC) No 2216/78 (31978R2216), Syria: cooperation agreement

OJ publication 27 September 1978; text 31978R2216, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31978R2216. -/

namespace Reg1978_2216

/-- Art. 1: approval of the Syria: cooperation agreement on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1978, 9, 27⟩
  commencement := some .dayFollowing
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 28 September 1978. -/
theorem effective_eq : regulation.effective = ⟨1978, 9, 28⟩ := by decide

end Reg1978_2216

/-! ## Council Regulation (EEC) No 2457/78 (31978R2457), Tunisia: wines with designation of origin

OJ publication 21 October 1978; text 31978R2457, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31978R2457. -/

namespace Reg1978_2457

/-- Art. 1: approval of the Tunisia: wines with designation of origin on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1978, 10, 21⟩
  commencement := some .dayFollowing
  approved := .exchangeOfLetters
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 22 October 1978. -/
theorem effective_eq : regulation.effective = ⟨1978, 10, 22⟩ := by decide

end Reg1978_2457

/-! ## Council Regulation (EEC) No 680/80 (31980R0680), Finland, Norway and Sweden: rectified United Kingdom duty-free quotas

OJ publication 22 March 1980; text 31980R0680, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31980R0680. -/

namespace Reg1980_680

/-- Art. 1: approval of the Finland, Norway and Sweden: rectified United Kingdom duty-free quotas on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1980, 3, 22⟩
  commencement := some (.nthDayFollowing 3)
  approved := .exchangeOfLetters
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 25 March 1980. -/
theorem effective_eq : regulation.effective = ⟨1980, 3, 25⟩ := by decide

end Reg1980_680

/-! ## Council Regulation (EEC) No 1492/81 (31981R1492), Switzerland and Austria: Greek text of the Community transit extension

OJ publication 4 June 1981; text 31981R1492, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31981R1492. -/

namespace Reg1981_1492

/-- Art. 1: approval of the Switzerland and Austria: Greek text of the Community transit extension on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1981, 6, 4⟩
  commencement := some (.nthDayFollowing 3)
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 7 June 1981. -/
theorem effective_eq : regulation.effective = ⟨1981, 6, 7⟩ := by decide

end Reg1981_1492

/-! ## Council Regulation (EEC) No 2613/82 (31982R2613), Brazil: framework agreement for cooperation

OJ publication 4 October 1982; text 31982R2613, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31982R2613. -/

namespace Reg1982_2613

/-- Art. 1: approval of the Brazil: framework agreement for cooperation on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1982, 10, 4⟩
  commencement := some .dayFollowing
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 5 October 1982. -/
theorem effective_eq : regulation.effective = ⟨1982, 10, 5⟩ := by decide

end Reg1982_2613

/-! ## Council Regulation (EEC) No 2690/82 (31982R2690), Switzerland: amendment of the Community transit agreement

OJ publication 8 October 1982; text 31982R2690, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31982R2690. -/

namespace Reg1982_2690

/-- Art. 1: approval of the Switzerland: amendment of the Community transit agreement on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1982, 10, 8⟩
  commencement := some .dayFollowing
  approved := .exchangeOfLetters
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 9 October 1982. -/
theorem effective_eq : regulation.effective = ⟨1982, 10, 9⟩ := by decide

end Reg1982_2690

/-! ## Council Regulation (EEC) No 971/83 (31983R0971), Guinea: fishing agreement

OJ publication 27 April 1983; text 31983R0971, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31983R0971. -/

namespace Reg1983_971

/-- Art. 1: approval of the Guinea: fishing agreement on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1983, 4, 27⟩
  commencement := some (.nthDayFollowing 3)
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 30 April 1983. -/
theorem effective_eq : regulation.effective = ⟨1983, 4, 30⟩ := by decide

end Reg1983_971

/-! ## Council Regulation (EEC) No 1457/83 (31983R1457), Brazil: Art. 10 of the framework agreement

OJ publication 8 June 1983; text 31983R1457, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31983R1457. -/

namespace Reg1983_1457

/-- Art. 1: approval of the Brazil: Art. 10 of the framework agreement on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1983, 6, 8⟩
  commencement := some .dayFollowing
  approved := .exchangeOfLetters
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 9 June 1983. -/
theorem effective_eq : regulation.effective = ⟨1983, 6, 9⟩ := by decide

end Reg1983_1457

/-! ## Council Regulation (EEC) No 477/84 (31984R0477), Sao Tome and Principe: fishing agreement

OJ publication 25 February 1984; text 31984R0477, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31984R0477. -/

namespace Reg1984_477

/-- Art. 1: approval of the Sao Tome and Principe: fishing agreement on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1984, 2, 25⟩
  commencement := some (.nthDayFollowing 3)
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 28 February 1984. -/
theorem effective_eq : regulation.effective = ⟨1984, 2, 28⟩ := by decide

end Reg1984_477

/-! ## Council Regulation (EEC) No 1243/84 (31984R1243), India: restoration of preferential sugar

OJ publication 5 May 1984; text 31984R1243, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31984R1243. -/

namespace Reg1984_1243

/-- Art. 1: approval of the India: restoration of preferential sugar on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1984, 5, 5⟩
  commencement := some .dayFollowing
  approved := .exchangeOfLetters
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 6 May 1984. -/
theorem effective_eq : regulation.effective = ⟨1984, 5, 6⟩ := by decide

end Reg1984_1243

/-! ## Council Regulation (EEC) No 1763/84 (31984R1763), ACP sugar: accession of Saint Christopher and Nevis to Protocol 7

OJ publication 26 June 1984; text 31984R1763, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31984R1763. -/

namespace Reg1984_1763

/-- Art. 1: approval of the ACP sugar: accession of Saint Christopher and Nevis to Protocol 7 on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1984, 6, 26⟩
  commencement := some .dayFollowing
  approved := .exchangeOfLetters
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 27 June 1984. -/
theorem effective_eq : regulation.effective = ⟨1984, 6, 27⟩ := by decide

end Reg1984_1763

/-! ## Council Regulation (EEC) No 1764/84 (31984R1764), ACP sugar: accession of Ivory Coast to Protocol 7

OJ publication 26 June 1984; text 31984R1764, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31984R1764. -/

namespace Reg1984_1764

/-- Art. 1: approval of the ACP sugar: accession of Ivory Coast to Protocol 7 on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1984, 6, 26⟩
  commencement := some .dayFollowing
  approved := .exchangeOfLetters
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 27 June 1984. -/
theorem effective_eq : regulation.effective = ⟨1984, 6, 27⟩ := by decide

end Reg1984_1764

/-! ## Council Regulation (EEC) No 1966/84 (31984R1966), Equatorial Guinea: fishing agreement

OJ publication 16 July 1984; text 31984R1966, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31984R1966. -/

namespace Reg1984_1966

/-- Art. 1: approval of the Equatorial Guinea: fishing agreement on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1984, 7, 16⟩
  commencement := some (.nthDayFollowing 3)
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 19 July 1984. -/
theorem effective_eq : regulation.effective = ⟨1984, 7, 19⟩ := by decide

end Reg1984_1966

/-! ## Council Regulation (EEC) No 3565/84 (31984R3565), Israel: third additional protocol

OJ publication 20 December 1984; text 31984R3565, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31984R3565. -/

namespace Reg1984_3565

/-- Art. 1: approval of the Israel: third additional protocol on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1984, 12, 20⟩
  commencement := some .dayFollowing
  approved := .protocol
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 21 December 1984. -/
theorem effective_eq : regulation.effective = ⟨1984, 12, 21⟩ := by decide

end Reg1984_3565

/-! ## Council Regulation (EEC) No 4017/86 (31986R4017), Switzerland and Austria: Spanish and Portuguese texts of the Community transit extension

OJ publication 31 December 1986; text 31986R4017, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31986R4017. -/

namespace Reg1986_4017

/-- Art. 1: approval of the Switzerland and Austria: Spanish and Portuguese texts of the Community transit extension on behalf of the Community. Art. 2: the President's
    duty. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1986, 12, 31⟩
  commencement := some (.nthDayFollowing 3)
  approved := .agreement
  action := .notifyCompletion
  mandate := .required

/-- Arts. 1 to 3: the regulation takes effect on 3 January 1987. -/
theorem effective_eq : regulation.effective = ⟨1987, 1, 3⟩ := by decide

end Reg1986_4017

/-! ## Council Regulation (EEC) No 3941/90 (31990R3941), Tanzania: fishing agreement

OJ publication 31 December 1990; text 31990R3941, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31990R3941. -/

namespace Reg1990_3941

/-- Art. 1: approval of the Tanzania: fishing agreement on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1990, 12, 31⟩
  commencement := some (.nthDayFollowing 3)
  approved := .agreement
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 3 January 1991. -/
theorem effective_eq : regulation.effective = ⟨1991, 1, 3⟩ := by decide

end Reg1990_3941

/-! ## Council Regulation (EEC) No 519/93 (31993R0519), Estonia: fisheries relations

OJ publication 9 March 1993; text 31993R0519, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31993R0519. -/

namespace Reg1993_519

/-- Art. 1: approval of the Estonia: fisheries relations on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1993, 3, 9⟩
  commencement := some (.nthDayFollowing 3)
  approved := .agreement
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 12 March 1993. -/
theorem effective_eq : regulation.effective = ⟨1993, 3, 12⟩ := by decide

end Reg1993_519

/-! ## Council Regulation (EEC) No 520/93 (31993R0520), Latvia: fisheries relations

OJ publication 9 March 1993; text 31993R0520, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31993R0520. -/

namespace Reg1993_520

/-- Art. 1: approval of the Latvia: fisheries relations on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1993, 3, 9⟩
  commencement := some (.nthDayFollowing 3)
  approved := .agreement
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 12 March 1993. -/
theorem effective_eq : regulation.effective = ⟨1993, 3, 12⟩ := by decide

end Reg1993_520

/-! ## Council Regulation (EEC) No 521/93 (31993R0521), Lithuania: fisheries relations

OJ publication 9 March 1993; text 31993R0521, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31993R0521. -/

namespace Reg1993_521

/-- Art. 1: approval of the Lithuania: fisheries relations on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1993, 3, 9⟩
  commencement := some (.nthDayFollowing 3)
  approved := .agreement
  action := .designateSignatory
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 12 March 1993. -/
theorem effective_eq : regulation.effective = ⟨1993, 3, 12⟩ := by decide

end Reg1993_521

/-! ## Council Regulation (EEC) No 3329/93 (31993R3329), Dominica: fisheries agreement

OJ publication 4 December 1993; text 31993R3329, https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:31993R3329. -/

namespace Reg1993_3329

/-- Art. 1: approval of the Dominica: fisheries agreement on behalf of the Community. Art. 2: the President's
    mandate. Art. 3: entry into force of the regulation. -/
def regulation : Regulation Instrument Action where
  publication := ⟨1993, 12, 4⟩
  commencement := some (.nthDayFollowing 3)
  approved := .agreement
  action := .notifyAndDesignate
  mandate := .authorised

/-- Arts. 1 to 3: the regulation takes effect on 7 December 1993. -/
theorem effective_eq : regulation.effective = ⟨1993, 12, 7⟩ := by decide

end Reg1993_3329

end EuLaw.Trade.Conclusions
