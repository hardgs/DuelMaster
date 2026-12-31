-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16509093, "Royal Keeper", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is flipped face-up, it gains 300 ATK and DEF until the end of the turn.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 300, dur = "end_turn" })
    end,
  }
end)
