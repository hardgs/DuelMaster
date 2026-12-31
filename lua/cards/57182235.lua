-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57182235, "Token Thanksgiving", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy all tokens on the field. Increase your Life Points by the number of tokens destroyed x 800 points.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { isToken = true }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "healPer", who = "me", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 800 })
    end,
  }
end)
