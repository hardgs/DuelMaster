-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32744558, "R-Genex Overseer", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned, you can Special Summon 1 Level 3 or lower \"Genex\" monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "genex" }, kind = "monster", levelMax = 3 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
