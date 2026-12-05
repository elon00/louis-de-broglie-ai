import LeanVerify.Correctness
namespace LeanVerify
def louis_de_broglie_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (louis_de_broglie_aiDisburse louis_de_broglie_aiInitReserve 7 200).isSome = true := by decide
example : louis_de_broglie_aiDisburse louis_de_broglie_aiInitReserve 9 200 = none := by decide
example : louis_de_broglie_aiDisburse louis_de_broglie_aiInitReserve 7 600 = none := by decide
end LeanVerify
