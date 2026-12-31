-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18960169, "Goblin Decoy Squad", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    description = "When this card inflicts Battle Damage to your opponent, you can draw 1 card.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
