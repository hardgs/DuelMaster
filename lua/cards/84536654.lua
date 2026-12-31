-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84536654, "Form Change", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 \"HERO\" Fusion Monster you control; return it to the Extra Deck, then Special Summon from your Extra Deck, 1 \"Masked HERO\" monster with the same Level as that monster's original Level, but with a different name. (This Special Summon is treated as a Special Summon with \"Mask Change\".)",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "hero" }, kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mask change" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
