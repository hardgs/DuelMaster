-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27750191, "Yokotuner", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 1 Tuner from your hand or Graveyard, but it has its effects negated.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
