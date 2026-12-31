-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(2851070, "Reflect Bounder", function(c)
  c:ignition{
    range = { "monster" },
    description = "Before damage calculation, if this card is being attacked by an opponent's monster, and was in face-up Attack Position at the start of the Damage Step: Inflict damage to your opponent equal to the attacking monster's ATK.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If you do, after damage calculation: Destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
