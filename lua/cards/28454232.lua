-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28454232, "Enneacraft - Asta.PIXEA", function(c)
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
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a card or effect that targets a card(s) you control (Quick Effect): You can change this face-down card to face-up Defense Position; negate that effect, then you can banish (face-down) 1 random card from your opponent's hand.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "hand", filter = { faceUp = false }, n = { min = 1, max = 1 } }, faceDown = true })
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
