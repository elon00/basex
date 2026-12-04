import LeanVerify.Correctness
namespace LeanVerify
def basexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (basexMint basexInit 2 (2 * basexUnitCostWei)).isSome = true := by decide
example : basexMint { basexInit with locked := 2 } 1 basexUnitCostWei = none := by decide
example : basexAcceptOwner basexInit 0 = none := by decide
end LeanVerify
