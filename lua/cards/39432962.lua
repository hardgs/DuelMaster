-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39432962, "Dododo Witch", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned: You can Special Summon 1 \"Dododo\" monster from your hand in Attack Position or face-down Defense Position, except \"Dododo Witch\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "dododo" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
