-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86750474, "Trickstar Foxglove Witch", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can inflict 200 damage to your opponent for each card they control.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this Link Summoned card is destroyed by battle or effect: You can Special Summon 1 Link-2 or lower \"Trickstar\" monster from your Extra Deck, then inflict 200 damage to your opponent for each card they control.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "trickstar" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
