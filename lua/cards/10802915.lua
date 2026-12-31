-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(10802915, "Tour Guide From the Underworld", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 1 Level 3 Fiend monster from your hand or Deck, but negate its effects, also it cannot be used as Synchro Material.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { race = "Fiend", kind = "monster", level = 3 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
