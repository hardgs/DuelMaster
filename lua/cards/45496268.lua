-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45496268, "Super Defense Robot Elephan", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 1 \"Super Defense Robot\" monster or \"Orbital 7\" from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "super defense robot", "orbital 7" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can target 1 \"Super Defense Robot\" monster or \"Orbital 7\" you control; it becomes Level 8 until the end of this turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "super defense robot", "orbital 7" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
