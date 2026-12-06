import LeanVerify.Correctness
namespace LeanVerify
def reputex_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (reputex_runMint reputex_runInit 2 (2 * reputex_runUnitCostWei)).isSome = true := by decide
example : reputex_runMint { reputex_runInit with locked := 2 } 1 reputex_runUnitCostWei = none := by decide
example : reputex_runAcceptOwner reputex_runInit 0 = none := by decide
end LeanVerify
