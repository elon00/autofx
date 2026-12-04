-- Grounded in autofx (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def autofxUnitCostWei : Nat := 100000
def autofxMaxCap : Nat := 10000
def autofxDecimals : Nat := 18
inductive AutofxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
