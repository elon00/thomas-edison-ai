import LeanVerify.Invariants
namespace LeanVerify
theorem thomas_edison_ai_curve_price_nonzero (supply : Nat) :
    thomas_edison_aiCurvePrice supply > 0 := by
  unfold thomas_edison_aiCurvePrice thomas_edison_aiInitialPrice
  omega

theorem thomas_edison_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : thomas_edison_aiDisburse st caller amt = none := by
  simp [thomas_edison_aiDisburse, hAuth]

theorem thomas_edison_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : thomas_edison_aiDisburse st caller amt = none := by
  unfold thomas_edison_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
