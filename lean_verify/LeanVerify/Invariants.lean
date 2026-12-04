import LeanVerify.Transitions
namespace LeanVerify
def patikadev999SupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= patikadev999MaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
