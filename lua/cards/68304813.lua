-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68304813, "Precious Cards from Beyond", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When you Tribute Summon a monster using 2 or more Tributes: Draw 2 cards.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
