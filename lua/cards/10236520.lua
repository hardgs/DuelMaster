-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10236520, "Goe Goe the Gallant Ninja", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "When this card inflicts Battle Damage to your opponent: Your opponent must discard 2 random cards.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "discard", n = 2, filter = {} })
    end,
  }
end)
