-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21501961, "Pair Bear Scare!!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Your opponent can reveal 1 \"Pair Bear Scare!!\" in their hand or Deck, and if they do, each player gains 2000 LP. Otherwise, you destroy 1 monster your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 2,
    event = "sent_to_grave",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent from the field to the GY: Add this card to your opponent's hand.",
    condition = function(g) return kit.self_ok(g, "card") and g.event.from ~= "hand" and g.event.from ~= "deck" and g.event.from ~= "extra" end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
