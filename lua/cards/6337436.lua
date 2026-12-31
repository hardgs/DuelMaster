-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6337436, "Rapid-Fire Magician", function(c)
  c:ignition{
    range = { "monster" },
    description = "Inflict 400 damage to your opponent each time you activate a Normal Spell Card.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 400, who = "opponent" })
    end,
  }
end)
