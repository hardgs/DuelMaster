-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16178681, "Odd-Eyes Pendulum Dragon", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    description = "During your End Phase: You can destroy this card, and if you do, add 1 Pendulum Monster with 1500 or less ATK from your Deck to your hand.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", atkMax = 1500 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    mandatory = true,
    description = "If this card battles an opponent's monster, any battle damage this card inflicts to your opponent is doubled.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
