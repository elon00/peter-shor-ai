import LeanVerify.Invariants
namespace LeanVerify
theorem peter_shor_ai_curve_price_nonzero (supply : Nat) :
    peter_shor_aiCurvePrice supply > 0 := by
  unfold peter_shor_aiCurvePrice peter_shor_aiInitialPrice
  omega

theorem peter_shor_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : peter_shor_aiDisburse st caller amt = none := by
  simp [peter_shor_aiDisburse, hAuth]

theorem peter_shor_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : peter_shor_aiDisburse st caller amt = none := by
  unfold peter_shor_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
