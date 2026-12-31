-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85899505, "Timaeus the United Magical Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "After this card is Special Summoned, it is unaffected by other cards' effects until the end of your next turn.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    description = "If this card battles, during damage calculation: You can make this card gain 100 ATK for each Spell in the GYs and banishment.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 100, dur = "end_turn" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "During your opponent's turn (Quick Effect): You can target 1 Spell/Trap on the field; destroy it.",
    condition = function(g) return (not g.isMyTurn) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
