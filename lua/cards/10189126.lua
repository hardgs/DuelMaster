-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10189126, "Masked Sorcerer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "When this card inflicts Battle Damage to your opponent's Life Points, draw 1 card from your Deck.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
