import LeanVerify.Invariants
namespace LeanVerify
theorem subrahmanyan_chandrasekhar_ai_curve_price_nonzero (supply : Nat) :
    subrahmanyan_chandrasekhar_aiCurvePrice supply > 0 := by
  unfold subrahmanyan_chandrasekhar_aiCurvePrice subrahmanyan_chandrasekhar_aiInitialPrice
  omega

theorem subrahmanyan_chandrasekhar_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : subrahmanyan_chandrasekhar_aiDisburse st caller amt = none := by
  simp [subrahmanyan_chandrasekhar_aiDisburse, hAuth]

theorem subrahmanyan_chandrasekhar_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : subrahmanyan_chandrasekhar_aiDisburse st caller amt = none := by
  unfold subrahmanyan_chandrasekhar_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
