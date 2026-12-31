-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66150724, "PenduLuMoon", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can add 1 face-up \"Pendulum\" Pendulum Monster from your Extra Deck to your hand, then destroy this card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { names = { "pendulum" }, kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During your Main Phase: You can add up to 2 face-up Pendulum Monsters from your Extra Deck to your hand, with Levels between the Pendulum Scales of the 2 cards in your Pendulum Zones, also for the rest of this turn, until you Pendulum Summon, you cannot activate monster effects, and the effects of a",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 2 } }, reveal = true })
      kit.op(g, { op = "pendulumSummon" })
    end,
  }
end)
