-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36224040, "Rank-Up-Magic Zexal Force", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 Xyz Monster you control; Special Summon from your Extra Deck, 1 \"Utopia\" or \"ZW -\" monster that is 1 Rank higher than that monster you control, by using it as material, and if you do, take 1 \"ZW -\" or \"ZS -\" monster from your Deck and place it on top of your Deck. (This is treated as an Xyz",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", isXyz = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "top" })
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
