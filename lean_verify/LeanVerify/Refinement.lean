import LeanVerify.Correctness
namespace LeanVerify
def thomas_edison_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (thomas_edison_aiDisburse thomas_edison_aiInitReserve 7 200).isSome = true := by decide
example : thomas_edison_aiDisburse thomas_edison_aiInitReserve 9 200 = none := by decide
example : thomas_edison_aiDisburse thomas_edison_aiInitReserve 7 600 = none := by decide
end LeanVerify
