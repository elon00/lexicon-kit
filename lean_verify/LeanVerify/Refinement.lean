import LeanVerify.Correctness
namespace LeanVerify
def lexicon_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (lexicon_kitMint lexicon_kitInit 2 (2 * lexicon_kitUnitCostWei)).isSome = true := by decide
example : lexicon_kitMint { lexicon_kitInit with locked := 2 } 1 lexicon_kitUnitCostWei = none := by decide
example : lexicon_kitAcceptOwner lexicon_kitInit 0 = none := by decide
end LeanVerify
