-- Grounded in celest-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def celest_runUnitCostWei : Nat := 100000
def celest_runMaxCap : Nat := 10000
def celest_runDecimals : Nat := 18
inductive CelestRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
