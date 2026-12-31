-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29436665, "Dark Eradicator Warlock", function(c)
  c:ignition{
    range = { "monster" },
    description = "Each time a Normal Spell Card is activated, inflict 1000 damage to your opponent immediately after it resolves.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
