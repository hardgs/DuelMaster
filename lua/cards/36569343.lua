-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36569343, "Brushfire Knight", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When a FIRE monster is destroyed and sent to your Graveyard: Send 1 FIRE monster from your Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { attribute = "FIRE", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "destroyed",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When this card is destroyed and sent to the Graveyard: Send 1 FIRE monster from your Deck to the Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { attribute = "FIRE", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
