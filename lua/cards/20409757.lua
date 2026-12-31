-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20409757, "Timegazer Magician", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "[ Pendulum Effect ] \nYou must control no monsters to activate this card. If a Pendulum Monster you control battles, your opponent cannot activate Trap Cards until the end of the Damage Step. Unless you have a \"Magician\" card or \"Odd-Eyes\" card in your other Pendulum Zone, this card's Pendulum Scale ",
    operation = function(g)
      kit.op(g, { op = "lock", who = "opponent", kind = "trap", dur = "end_turn" })
    end,
  }
end)
