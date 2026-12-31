-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46480475, "Discord", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Neither player can Synchro Summon. Send this card to the Graveyard during your 3rd End Phase after activation.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
