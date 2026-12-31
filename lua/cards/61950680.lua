-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61950680, "Emblema Salvation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 1 face-up \"Centur-Ion\" Monster Card from your Spell & Trap Zone, then target 1 card your opponent controls; banish it.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
