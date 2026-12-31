-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83257450, "The Unstoppable Exodia Incarnate", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if this card battles, during damage calculation: You can make this card gain ATK equal to your LP.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when a Spell/Trap Card or effect is activated (Quick Effect): You can negate that activation.",
    condition = function(g) return (g.chainLink ~= nil) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase: You can Set 1 \"Exodd\" or \"Obliterate!!!\" Spell/Trap from your Deck.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "exodd", "obliterate!!!" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Standby Phase: Lose 1000 LP.",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
