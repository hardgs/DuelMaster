-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46411259, "Metamorphosis", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Tribute 1 monster. Special Summon 1 Fusion Monster from your Extra Deck with the same Level as the Tributed monster.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
