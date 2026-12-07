import LeanVerify.Transitions
namespace LeanVerify
def babbage_difference_calcSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= babbage_difference_calcMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
