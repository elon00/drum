-- Grounded in drum (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def drumUnitCostWei : Nat := 1
def drumMaxCap : Nat := 10000
def drumDecimals : Nat := 9
inductive DrumErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
