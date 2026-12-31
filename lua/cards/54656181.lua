-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54656181, "Colonel on C-String", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 2 Level 4 or lower Warrior monsters with different names from your hand in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Warrior", kind = "monster", levelMax = 4 }, n = { min = 2, max = 2 } }, pos = "defense" })
    end,
  }
end)
