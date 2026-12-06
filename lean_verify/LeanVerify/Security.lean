import LeanVerify.Invariants
namespace LeanVerify
theorem kyber_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : kyber_runMint st amt val = none := by
  simp [kyber_runMint, hLock]

theorem kyber_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * kyber_runUnitCostWei) : kyber_runMint st amt val = none := by
  unfold kyber_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem kyber_run_zero_owner_rejected (st : ContractState) :
    kyber_runAcceptOwner st 0 = none := by
  simp [kyber_runAcceptOwner]
end LeanVerify
