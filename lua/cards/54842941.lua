-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54842941, "Enneacraft - Atori.MAR", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "At the end of the Battle Phase, if you have an \"Enneacraft\" card in your other Pendulum Zone: You can target 1 monster your opponent controls with less ATK than this card; destroy it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: Change all your opponent's monsters to face-down Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "facedown" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "During your turn, when your opponent activates a card or effect on the field (Quick Effect): You can change this face-down card to face-up Defense Position; negate the activation, and if you do, destroy that card.",
    condition = function(g) return g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "You can reveal this card in your hand; Special Summon 1 monster from your hand in face-down Defense Position.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
