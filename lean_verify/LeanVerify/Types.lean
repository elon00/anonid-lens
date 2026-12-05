-- Grounded in anonid-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def anonid_lensUnitCostWei : Nat := 100000
def anonid_lensMaxCap : Nat := 10000
def anonid_lensDecimals : Nat := 18
inductive AnonidLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
