-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80237445, "Artifact Mjollnir", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Set this card from your hand to your Spell & Trap Zone as a Spell.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned during your opponent's turn: Target 1 \"Artifact\" monster in your GY; Special Summon it in Defense Position, also you cannot Special Summon monsters until the end of the next turn, except \"Artifact\" monsters.",
    condition = function(g) return kit.self_ok(g, "card") and (not g.isMyTurn) end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "artifact" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "defense" })
    end,
  }
end)
