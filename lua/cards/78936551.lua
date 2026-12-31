-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(78936551, "Shafu, the Wheeled Mayakashi", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can target 1 \"Mayakashi\" monster in your GY, except \"Shafu, the Wheeled Mayakashi\"; Special Summon it in Defense Position, but negate its effects.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "mayakashi", "shafu, the wheeled mayakashi" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
