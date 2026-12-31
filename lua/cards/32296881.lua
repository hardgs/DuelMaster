-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32296881, "Bountiful Artemis", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time a Counter Trap Card is activated, immediately after it resolves, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
