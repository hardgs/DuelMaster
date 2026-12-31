-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(92332424, "Majesty Pegasus, the Dracoslayer", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you have a \"Dracoslayer\" or \"Majespecter\" card in your other Pendulum Zone: You can add 1 \"Dracoslayer\" Pendulum Monster with a different original name than that card from your Deck to your hand, then you can destroy 1 card in your Pendulum Zone.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "dracoslayer" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as a \"Majespecter\" card.)\n(Quick Effect): You can discard this card; for the rest of this turn, your opponent cannot target \"Dracoslayer\" monsters you control with card effects, also they cannot be destroyed by your opponent's card effects.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned by the effect of a \"Dracoslayer\" card, or Pendulum Summoned: You can add 1 Field Spell from your Deck to your hand, then discard 1 card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spell", isFieldSpell = true }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
