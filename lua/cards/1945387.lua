-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1945387, "Elemental HERO Nova Master", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
