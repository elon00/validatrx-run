import LeanVerify.Correctness
namespace LeanVerify
def validatrx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (validatrx_runMint validatrx_runInit 2 (2 * validatrx_runUnitCostWei)).isSome = true := by decide
example : validatrx_runMint { validatrx_runInit with locked := 2 } 1 validatrx_runUnitCostWei = none := by decide
example : validatrx_runAcceptOwner validatrx_runInit 0 = none := by decide
end LeanVerify
