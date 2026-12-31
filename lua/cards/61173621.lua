-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61173621, "Edge Imp Chain", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "When this card declares an attack: You can add 1 \"Edge Imp Chain\" from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "edge imp chain" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "If this card is sent from the hand or field to the Graveyard: You can add 1 \"Frightfur\" card from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "frightfur" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
