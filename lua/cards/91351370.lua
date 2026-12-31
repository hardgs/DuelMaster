-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91351370, "Black Whirlwind", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When a \"Blackwing\" monster is Normal Summoned to your field: You can add 1 \"Blackwing\" monster from your Deck to your hand with less ATK than that monster.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "blackwing" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
