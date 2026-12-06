import LeanVerify.Invariants
namespace LeanVerify
theorem validatrx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : validatrx_runMint st amt val = none := by
  simp [validatrx_runMint, hLock]

theorem validatrx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * validatrx_runUnitCostWei) : validatrx_runMint st amt val = none := by
  unfold validatrx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem validatrx_run_zero_owner_rejected (st : ContractState) :
    validatrx_runAcceptOwner st 0 = none := by
  simp [validatrx_runAcceptOwner]
end LeanVerify
