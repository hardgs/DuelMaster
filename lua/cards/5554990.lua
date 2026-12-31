-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5554990, "Wattberyx", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "When this card inflicts Battle Damage to your opponent by a direct attack, discard 1 random card from your opponent's hand.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
