-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(38667773, "Satellarknight Vega", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Summoned: You can Special Summon 1 \"tellarknight\" monster from your hand, except \"Satellarknight Vega\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "tellarknight" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
