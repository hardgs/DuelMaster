-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7565547, "Collected Power", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 face-up monster on the field; equip it with all Equip Cards on the field. If any of those Equip Cards is now equipped to an incorrect target, destroy that Equip Card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
