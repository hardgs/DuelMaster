-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4031928, "Change of Heart", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 monster your opponent controls; take control of it until the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
end)
