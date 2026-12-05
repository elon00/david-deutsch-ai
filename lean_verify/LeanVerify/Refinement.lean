import LeanVerify.Correctness
namespace LeanVerify
def david_deutsch_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (david_deutsch_aiDisburse david_deutsch_aiInitReserve 7 200).isSome = true := by decide
example : david_deutsch_aiDisburse david_deutsch_aiInitReserve 9 200 = none := by decide
example : david_deutsch_aiDisburse david_deutsch_aiInitReserve 7 600 = none := by decide
end LeanVerify
