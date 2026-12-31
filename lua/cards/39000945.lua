-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39000945, "Reflection of Endymion", function(c)
  c:ignition{
    range = { "spell", "field" },
    description = "Each time a Spell Card is activated, place 1 Spell Counter on this card when that Spell resolves.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "spell", "field" },
    description = "You can remove 3 Spell Counters from this card; Special Summon both this card from your Pendulum Zone and 1 monster from your hand that you can place a Spell Counter on, and if you do, place 1 Spell Counter on each.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "spell" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "counter", mode = "add", kind = "Spell", n = 1, sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can target 1 card your opponent controls, and 1 card you control with a Spell Counter, except this card; return that opponent's card and your card to the hand, then place the same number of Spell Counters on this card that your returned card had.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "opponent", filter = { kind = "spell", excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card with a Spell Counter is destroyed by battle: You can add 1 \"Endymion\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "endymion" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
