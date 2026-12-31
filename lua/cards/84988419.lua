-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84988419, "Bloom Diva the Melodious Choir", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle or card effects, also you take no battle damage from attacks involving this card.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    description = "If this card battles a Special Summoned monster, after damage calculation: You can inflict damage to your opponent equal to the difference between the original ATK of that opponent's monster and this card, and if you do, destroy that opponent's monster.",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
