-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20154092, "Chronomaly Cabrera Trebuchet", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can Tribute 1 other \"Chronomaly\" monster, then target 1 face-up monster your opponent controls; its ATK becomes 0 until the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "chronomaly" }, kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "setStat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, key = "atk", value = 0 })
    end,
  }
end)
