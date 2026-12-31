-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3715284, "Meklord Army Deployer Obbligato", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can activate this effect; destroy this card, and if you do, Special Summon 2 \"Meklord Army\" monsters from your Deck in Defense Position, except \"Meklord Army Deployer Obbligato\", also you cannot Special Summon monsters for the rest of this turn, except Machine monsters.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "meklord army" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "defense" })
    end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "sent_to_grave",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is sent to the GY: You can activate this effect; during the End Phase of this turn, you can inflict 100 damage to your opponent for each \"Meklord\" monster you control.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 100, who = "opponent" })
    end,
  }
end)
