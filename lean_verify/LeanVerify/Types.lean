-- Grounded in patikadev999 (bnb-chain-practicum-cohort-iv/hardhat-docs/contracts/Counter.sol, bnb-chain-practicum-cohort-iv/hardhat-docs/contracts/Lock.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol)
namespace LeanVerify
def patikadev999UnitCostWei : Nat := 100000
def patikadev999MaxCap : Nat := 10000
def patikadev999Decimals : Nat := 9
inductive Patikadev999Err where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
