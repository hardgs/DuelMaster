-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19502505, "Silent Paladin", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can add 1 \"Silent Swordsman LV3\" or \"Silent Magician LV4\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "silent swordsman lv3", "silent magician lv4" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "when a Spell Card is activated that targets exactly 1 monster you control (and no other cards): You can negate the activation.",
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle, or if this card in its owner's control is destroyed by an opponent's card effect: You can target 1 LIGHT \"LV\" monster in your Graveyard; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "lv" }, attribute = "LIGHT", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
