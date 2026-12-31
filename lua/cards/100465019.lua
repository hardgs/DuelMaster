-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(100465019, "Rogue, the Dagger of Endymion", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can add 1 card that mentions \"Spell Counter\" in its effect or 1 \"Endymion\" card from your Deck to your hand, except \"Rogue, the Dagger of Endymion\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "spell counter", "endymion" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase, if you have \"Regulus, the Prince of Endymion\" in your field or GY (Quick Effect): You can target 1 card your opponent controls; give control of this card to your opponent, and if you do, destroy that card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "self", n = { min = 1, max = 99, all = true } }, who = "opponent" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
