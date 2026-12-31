-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71107816, "The Bistro Butcher", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "When this card inflicts Battle Damage to your opponent, your opponent draws 2 cards.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "opponent" })
    end,
  }
end)
