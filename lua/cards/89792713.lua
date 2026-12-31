-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89792713, "Nordic Relic Laevateinn", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster on the field that destroyed a monster by battle this turn; destroy it. Cards and effects cannot be activated in response to this card's activation.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
