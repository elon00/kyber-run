import LeanVerify.Correctness
namespace LeanVerify
def kyber_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (kyber_runMint kyber_runInit 2 (2 * kyber_runUnitCostWei)).isSome = true := by decide
example : kyber_runMint { kyber_runInit with locked := 2 } 1 kyber_runUnitCostWei = none := by decide
example : kyber_runAcceptOwner kyber_runInit 0 = none := by decide
end LeanVerify
