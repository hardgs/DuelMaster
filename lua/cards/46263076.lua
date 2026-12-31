-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46263076, "Earthbound Immortal Ccapac Apu", function(c)
  c:ignition{
    range = { "monster" },
    description = "If there is no face-up Field Spell on the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card can attack directly.",
    props = { "direct_attack" },
  }
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle: Inflict damage to your opponent equal to the destroyed monster's original ATK.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
