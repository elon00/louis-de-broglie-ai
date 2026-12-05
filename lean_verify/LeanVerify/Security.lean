import LeanVerify.Invariants
namespace LeanVerify
theorem louis_de_broglie_ai_curve_price_nonzero (supply : Nat) :
    louis_de_broglie_aiCurvePrice supply > 0 := by
  unfold louis_de_broglie_aiCurvePrice louis_de_broglie_aiInitialPrice
  omega

theorem louis_de_broglie_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : louis_de_broglie_aiDisburse st caller amt = none := by
  simp [louis_de_broglie_aiDisburse, hAuth]

theorem louis_de_broglie_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : louis_de_broglie_aiDisburse st caller amt = none := by
  unfold louis_de_broglie_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
