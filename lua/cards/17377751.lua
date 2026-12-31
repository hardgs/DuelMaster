-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17377751, "Blackwing - Gram the Shining Star", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "synchro_summoned",
    description = "When this card is Synchro Summoned: You can Special Summon 1 Level 4 or lower non-Tuner \"Blackwing\" monster from your hand, but its effects are negated.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "blackwing" }, kind = "monster", levelMax = 4, nonTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
