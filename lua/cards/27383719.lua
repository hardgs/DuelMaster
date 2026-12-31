-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27383719, "S-Force Lapcewell", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can target 1 \"S-Force\" monster in your GY, except \"S-Force Lapcewell\"; Special Summon it.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "s-force", "s-force lapcewell" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish 1 \"S-Force\" card from your hand; destroy all of your opponent's monsters in the same columns as your \"S-Force\" monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { names = { "s-force" }, kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
