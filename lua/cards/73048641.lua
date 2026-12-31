-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73048641, "Half Shut", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 face-up monster on the field; it cannot be destroyed by battle this turn, also its ATK is halved until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
    end,
  }
end)
