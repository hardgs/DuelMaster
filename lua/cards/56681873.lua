-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56681873, "Terratiger, the Empowered Warrior", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 1 Level 4 or lower Normal Monster from your hand in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", levelMax = 4, isNormal = true }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
