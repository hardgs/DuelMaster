-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30525991, "Witch Doctor of Sparta", function(c)
  c:ignition{
    range = { "monster" },
    description = "Inflict 500 damage to your opponent each time a monster(s) is Special Summoned from either player's Deck.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
