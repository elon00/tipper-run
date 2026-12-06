-- Grounded in tipper-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def tipper_runUnitCostWei : Nat := 100000
def tipper_runMaxCap : Nat := 10000
def tipper_runDecimals : Nat := 18
inductive TipperRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
