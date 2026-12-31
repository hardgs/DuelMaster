-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(30131474, "Borrel Supplier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During each Standby Phase, if you control a \"Borrel\" Link Monster: You can target 1 \"Rokket\" monster in your GY; Special Summon it, but destroy it during the End Phase.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "rokket" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
