-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69257165, "Mind Pollutant", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 monster to target 1 monster of that Level your opponent controls; take control of that target until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "control", sel = { t = "target", n = { min = 1, max = 99, all = true } }, who = "me" })
    end,
  }
end)
