-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1557341, "Rose, Warrior of Revenge", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_end",
    mandatory = true,
    description = "When this card inflicts battle damage to your opponent: Inflict 300 damage to your opponent.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
