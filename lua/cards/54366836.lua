-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54366836, "Number 54: Lion Heart", function(c)
  c:ignition{
    range = { "monster" },
    description = "When you take battle damage from battles involving this card: Inflict damage to your opponent equal to the amount of battle damage you took.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    description = "If this card battles an opponent's monster, during damage calculation (in either player's turn): You can detach 1 Xyz Material from this card; your opponent takes any battle damage you would have taken from that battle.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
