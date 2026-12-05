-- Grounded in stakr (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def stakrUnitCostWei : Nat := 1
def stakrMaxCap : Nat := 10000
def stakrDecimals : Nat := 9
inductive StakrErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
