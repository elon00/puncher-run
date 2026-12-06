-- Grounded in puncher-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def puncher_runUnitCostWei : Nat := 100000
def puncher_runMaxCap : Nat := 10000
def puncher_runDecimals : Nat := 18
inductive PuncherRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
