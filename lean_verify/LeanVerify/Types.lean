-- Grounded in kyber-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def kyber_runUnitCostWei : Nat := 100000
def kyber_runMaxCap : Nat := 10000
def kyber_runDecimals : Nat := 18
inductive KyberRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
