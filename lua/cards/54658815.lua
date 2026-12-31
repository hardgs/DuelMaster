-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54658815, "Remote Rebirth", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 1 monster in your opponent's GY; Special Summon it in an opponent's Main Monster Zone your Link Monster points to.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "opponent", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
