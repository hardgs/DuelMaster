-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91712985, "Kamion, the Timelord", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or card effects.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "At the end of the Battle Phase, if this card battled: Shuffle 1 card your opponent controls into the Deck, and if you do, inflict 500 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase: Shuffle this card into the Deck.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
