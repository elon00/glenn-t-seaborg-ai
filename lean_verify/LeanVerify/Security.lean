import LeanVerify.Invariants
namespace LeanVerify
theorem glenn_t_seaborg_ai_curve_price_nonzero (supply : Nat) :
    glenn_t_seaborg_aiCurvePrice supply > 0 := by
  unfold glenn_t_seaborg_aiCurvePrice glenn_t_seaborg_aiInitialPrice
  omega

theorem glenn_t_seaborg_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : glenn_t_seaborg_aiDisburse st caller amt = none := by
  simp [glenn_t_seaborg_aiDisburse, hAuth]

theorem glenn_t_seaborg_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : glenn_t_seaborg_aiDisburse st caller amt = none := by
  unfold glenn_t_seaborg_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
