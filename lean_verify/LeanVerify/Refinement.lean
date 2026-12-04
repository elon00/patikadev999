import LeanVerify.Correctness
namespace LeanVerify
def patikadev999Init : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (patikadev999Mint patikadev999Init 2 (2 * patikadev999UnitCostWei)).isSome = true := by decide
example : patikadev999Mint { patikadev999Init with locked := 2 } 1 patikadev999UnitCostWei = none := by decide
example : patikadev999AcceptOwner patikadev999Init 0 = none := by decide
end LeanVerify
