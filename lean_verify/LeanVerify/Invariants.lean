import LeanVerify.Transitions
namespace LeanVerify
def thomas_edison_aiCurvePrice (supply : Nat) : Nat :=
  thomas_edison_aiInitialPrice + thomas_edison_aiSlope * supply
end LeanVerify
