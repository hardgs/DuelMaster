-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52971673, "Token Sundae", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Destroy all Tokens you control, then destroy cards on the field up to the number of Tokens destroyed by this effect.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { isToken = true }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { isToken = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
