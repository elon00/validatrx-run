-- Grounded in validatrx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def validatrx_runUnitCostWei : Nat := 100000
def validatrx_runMaxCap : Nat := 10000
def validatrx_runDecimals : Nat := 18
inductive ValidatrxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
