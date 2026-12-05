import LeanVerify.Correctness
namespace LeanVerify
def glenn_t_seaborg_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (glenn_t_seaborg_aiDisburse glenn_t_seaborg_aiInitReserve 7 200).isSome = true := by decide
example : glenn_t_seaborg_aiDisburse glenn_t_seaborg_aiInitReserve 9 200 = none := by decide
example : glenn_t_seaborg_aiDisburse glenn_t_seaborg_aiInitReserve 7 600 = none := by decide
end LeanVerify
