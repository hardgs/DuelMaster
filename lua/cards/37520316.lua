-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37520316, "Mind Control", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 monster your opponent controls; until the End Phase, take control of that target, but it cannot declare an attack or be Tributed.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
end)
