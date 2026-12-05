import LeanVerify.Transitions
namespace LeanVerify
def david_deutsch_aiCurvePrice (supply : Nat) : Nat :=
  david_deutsch_aiInitialPrice + david_deutsch_aiSlope * supply
end LeanVerify
