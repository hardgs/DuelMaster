-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37931734, "Generaider Boss Fight", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 \"Generaider\" Field Spell directly from your Deck or GY, then your opponent draws 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "opponent" })
    end,
  }
end)
