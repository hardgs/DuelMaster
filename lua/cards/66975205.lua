-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66975205, "Yummyusment\u{2606}Mignon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "\"Yummy\" monsters you control gain 500 ATK for each LIGHT Beast monster on the field. If you control a Link-1 monster: You can target 1 Level 1 \"Yummy\" monster in your GY; Special Summon it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "yummy" }, kind = "monster", level = 1 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If this card is in your GY: You can target 2 \"Yummy\" monsters in your GY and/or banishment; place this card, and them, on the bottom of the Deck in any order.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = { "grave", "banished" }, who = "me", filter = { names = { "yummy" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
