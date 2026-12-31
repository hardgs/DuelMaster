-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40450317, "Ties of the Brethren", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 2000 LP, then target 1 Level 4 or lower monster you control; for the rest of this turn after this card resolves, you cannot Special Summon monsters, also Special Summon 2 monsters from your Deck, with the same Type, Attribute, and Level as that monster, but with different names from each other a",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", levelMax = 4 } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
