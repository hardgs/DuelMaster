-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99517131, "The Spell Absorbing Life", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Flip all face-down Defense Position Monster Cards on the field face-up. Flip Effects are not activated at this time. Increase your Life Points by 400 points for each Effect Monster Card on the field.",
    operation = function(g)
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
