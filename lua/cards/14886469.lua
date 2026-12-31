-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14886469, "Red Sprinter", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal or Special Summoned while you control no other monsters: You can Special Summon 1 Level 3 or lower Fiend-Type Tuner from your hand or Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Fiend", kind = "monster", levelMax = 3, isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
