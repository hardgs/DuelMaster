-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40143123, "Constellar Virgo", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon 1 Level 5 \"Constellar\" monster from your hand in face-up Defense Position.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "constellar" }, kind = "monster", level = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
