-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28373620, "Geri the Runick Fangs", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned from the Extra Deck: You can target 1 non-Quick-Play \"Runick\" Spell in your GY; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "runick" }, kind = "spell", isQuickPlay = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card is destroyed by battle: You can target 1 card on the field; destroy it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
