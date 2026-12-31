-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(27450400, "Cosmic Compass", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned: You can Special Summon a number of \"Compass Tokens\" (Machine/EARTH/Level 1/ATK 0/DEF 0) up to the number of monsters your opponent controls.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "compass tokens" }, race = "Machine", attribute = "EARTH", kind = "monster", level = 1, isToken = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
