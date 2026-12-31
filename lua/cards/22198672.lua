-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22198672, "Castle Link", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 Link Monster on the field; move it to a Main Monster Zone it points to on its controller's field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isLink = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
