-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87182127, "Ancient Gear Howitzer", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by other cards' effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can inflict 1000 damage to your opponent.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle and sent to the Graveyard: You can Special Summon 1 \"Ancient Gear\" monster from your Deck, ignoring its Summoning conditions.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ancient gear" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
