-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42709949, "Phalanx Pike", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The equipped monster gains 900 ATK for each card in either Graveyard that has the same name it does.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 900, dur = "end_turn" })
    end,
  }
end)
