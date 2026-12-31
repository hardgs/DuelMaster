-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23234094, "Evolsaur Elias", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned by the effect of an \"Evoltile\" monster: You can Special Summon 1 Level 6 or lower FIRE Dinosaur-Type monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dinosaur", attribute = "FIRE", kind = "monster", levelMax = 6 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
