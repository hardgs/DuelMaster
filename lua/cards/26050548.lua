-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26050548, "Extox Hydra", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card inflicts 1000 or more battle damage to your opponent: You can draw 1 card for every 1000 damage you inflicted.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
