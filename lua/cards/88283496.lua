-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(88283496, "Garmr of the Nordic Beasts", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    description = "If this card battles a Level 4 or lower monster, after damage calculation: You can return that monster to the hand.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
