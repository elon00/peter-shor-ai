import LeanVerify.Correctness
namespace LeanVerify
def peter_shor_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (peter_shor_aiDisburse peter_shor_aiInitReserve 7 200).isSome = true := by decide
example : peter_shor_aiDisburse peter_shor_aiInitReserve 9 200 = none := by decide
example : peter_shor_aiDisburse peter_shor_aiInitReserve 7 600 = none := by decide
end LeanVerify
