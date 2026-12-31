-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(79757784, "Tamtam the Melodious Diva", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned while you control a \"Melodious\" monster: You can add 1 \"Polymerization\" from your Deck or Graveyard to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = { "deck", "grave" }, filter = { names = { "polymerization" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    description = "If this card is sent to the Graveyard as a Fusion Material for a Fusion Summon: You can target 1 \"Melodious\" monster you control; it loses 500 ATK, and if it does, inflict 500 damage to your opponent.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "melodious" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -500, dur = "end_turn" })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
