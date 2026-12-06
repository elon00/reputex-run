-- Grounded in reputex-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def reputex_runUnitCostWei : Nat := 100000
def reputex_runMaxCap : Nat := 10000
def reputex_runDecimals : Nat := 18
inductive ReputexRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
