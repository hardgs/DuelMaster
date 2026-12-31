-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85684223, "Reaper on the Nightmare", function(c)
  c:ignition{
    range = { "monster" },
    description = "Destroy this card when it is targeted by the effect of a Spell, Trap, or Effect Monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card can attack your opponent's Life Points directly even if there is a monster on your opponent's side of the field.",
    props = { "direct_attack" },
  }
end)
