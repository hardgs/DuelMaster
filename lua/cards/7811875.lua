-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7811875, "Gravity Collapse", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate by sending 1 face-up Synchro Monster you control to the Graveyard when your opponent Summons a monster. Negate the Summon and destroy that card. Your opponent cannot Summon a monster until the End Phase of this turn.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
