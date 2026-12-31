-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15150365, "White Magical Hat", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "When this card inflicts Battle Damage to your opponent's Life Points, your opponent discards 1 card randomly from his/her hand.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "discardRandom", who = "opponent", n = 1 })
    end,
  }
end)
