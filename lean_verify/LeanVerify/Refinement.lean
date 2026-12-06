import LeanVerify.Correctness
namespace LeanVerify
def sitta_nuthatch_sorterInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (sitta_nuthatch_sorterMint sitta_nuthatch_sorterInit 2 (2 * sitta_nuthatch_sorterUnitCostWei)).isSome = true := by decide
example : sitta_nuthatch_sorterMint { sitta_nuthatch_sorterInit with locked := 2 } 1 sitta_nuthatch_sorterUnitCostWei = none := by decide
example : sitta_nuthatch_sorterAcceptOwner sitta_nuthatch_sorterInit 0 = none := by decide
end LeanVerify
