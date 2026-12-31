-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18063928, "Tin Goldfish", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 1 Level 4 monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
