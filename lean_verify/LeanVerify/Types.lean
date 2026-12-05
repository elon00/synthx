-- Grounded in synthx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def synthxUnitCostWei : Nat := 1
def synthxMaxCap : Nat := 10000
def synthxDecimals : Nat := 9
inductive SynthxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
