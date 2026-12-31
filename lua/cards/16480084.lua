-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16480084, "Evolsaur Pelta", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    description = "When this card is Special Summoned by the effect of an \"Evoltile\" monster: It gains 500 DEF.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, dur = "end_turn", def = 500 })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card was Special Summoned by the effect of an \"Evoltile\" monster, then is destroyed by battle: You can add 1 \"Evoltile\" monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "evoltile" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
