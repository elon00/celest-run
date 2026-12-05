import LeanVerify.Correctness
namespace LeanVerify
def celest_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (celest_runMint celest_runInit 2 (2 * celest_runUnitCostWei)).isSome = true := by decide
example : celest_runMint { celest_runInit with locked := 2 } 1 celest_runUnitCostWei = none := by decide
example : celest_runAcceptOwner celest_runInit 0 = none := by decide
end LeanVerify
