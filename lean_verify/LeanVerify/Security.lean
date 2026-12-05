import LeanVerify.Invariants
namespace LeanVerify
theorem david_deutsch_ai_curve_price_nonzero (supply : Nat) :
    david_deutsch_aiCurvePrice supply > 0 := by
  unfold david_deutsch_aiCurvePrice david_deutsch_aiInitialPrice
  omega

theorem david_deutsch_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : david_deutsch_aiDisburse st caller amt = none := by
  simp [david_deutsch_aiDisburse, hAuth]

theorem david_deutsch_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : david_deutsch_aiDisburse st caller amt = none := by
  unfold david_deutsch_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
