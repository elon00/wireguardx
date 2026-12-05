import LeanVerify.Transitions
namespace LeanVerify
def wireguardxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= wireguardxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
