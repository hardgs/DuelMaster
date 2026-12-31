-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45354718, "Lyrilusc - Bird Call", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Take 1 \"Lyrilusc\" monster from your Deck, and either add it to your hand or send it to the GY, then you can Special Summon 1 \"Lyrilusc\" monster with a different name from your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "lyrilusc" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
