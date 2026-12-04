import LeanVerify.Security
namespace LeanVerify
theorem patikadev999_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : patikadev999Mint st amt val = some st') :
    st'.totalSupply <= patikadev999MaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold patikadev999Mint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem patikadev999_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : patikadev999Mint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold patikadev999Mint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
