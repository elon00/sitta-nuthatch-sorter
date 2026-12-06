import LeanVerify.Transitions
namespace LeanVerify
def sitta_nuthatch_sorterSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= sitta_nuthatch_sorterMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
