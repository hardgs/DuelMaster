-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34130561, "Gaia the Magical Knight", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can Special Summon 1 Level 5 Dragon monster from your hand or GY in Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Dragon", kind = "monster", level = 5 }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
