-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82112775, "D.D.M. - Different Dimension Master", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can discard 1 Spell Card to Special Summon 1 of your removed from play monsters.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { kind = "spell" } })
    end,
  }
end)
