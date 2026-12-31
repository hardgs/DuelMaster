-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66206748, "Masked HERO Fountain", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can reveal this card in your hand; Special Summon 1 \"HERO\" monster from your hand in Defense Position.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "hero" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY by card effect, or to activate a card effect: You can Set 1 \"Mask Change\" from your Deck or GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mask change" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
