-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61587183, "Dark Scorpion - Chick the Yellow", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    description = "When this card inflicts Battle Damage to your opponent, you can activate 1 of these effects: \u{25cf} Target 1 card on the field; return that target to the hand.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
