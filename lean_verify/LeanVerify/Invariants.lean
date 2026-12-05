import LeanVerify.Transitions
namespace LeanVerify
def lexicon_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= lexicon_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
