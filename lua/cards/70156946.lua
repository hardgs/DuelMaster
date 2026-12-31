-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70156946, "Lantern Shark", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can activate this effect; Special Summon 1 Level 3, 4, or 5 WATER monster from your hand in Defense Position, except \"Lantern Shark\", also, you cannot Special Summon monsters from the Extra Deck for the rest of this turn, except Xyz Monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { attribute = "WATER", kind = "monster", level = 3 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
