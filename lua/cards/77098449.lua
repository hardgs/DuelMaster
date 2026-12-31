-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77098449, "Galaxy Wave", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time you Xyz Summon: Inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
