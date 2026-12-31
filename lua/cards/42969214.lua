-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42969214, "Aye-Iron", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can have this card gain 400 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
    end,
  }
end)
