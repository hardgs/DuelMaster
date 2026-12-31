-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10705656, "Widget Kid", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can Special Summon 1 Cyberse monster from your hand in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Cyberse", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
