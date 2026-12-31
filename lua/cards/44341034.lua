-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44341034, "Dark Bug", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    mandatory = true,
    description = "When this card is Normal Summoned, select and Special Summon 1 Level 3 Tuner monster from your Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", level = 3, isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
