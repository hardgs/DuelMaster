-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14342283, "Token Stampede", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "All Tokens in Attack Position gain 1000 ATK, also they cannot be destroyed by battle.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "field", filter = { isToken = true }, n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
