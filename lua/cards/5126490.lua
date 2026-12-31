-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5126490, "Neos Wiseman", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    description = "At the end of the Damage Step, if this card battled an opponent's monster: Inflict damage to your opponent equal to the ATK of the monster it battled, and you gain Life Points equal to that monster's DEF.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "def", mult = 1 })
    end,
  }
end)
