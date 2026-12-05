import LeanVerify.Invariants
namespace LeanVerify
theorem lexicon_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : lexicon_kitMint st amt val = none := by
  simp [lexicon_kitMint, hLock]

theorem lexicon_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * lexicon_kitUnitCostWei) : lexicon_kitMint st amt val = none := by
  unfold lexicon_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem lexicon_kit_zero_owner_rejected (st : ContractState) :
    lexicon_kitAcceptOwner st 0 = none := by
  simp [lexicon_kitAcceptOwner]
end LeanVerify
