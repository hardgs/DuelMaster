-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58297729, "Transmission Gear", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During damage calculation, if your monster battles an opponent's monster: Play rock-paper-scissors with your opponent. Make the losing player banish the battling monster they control, face-down.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
