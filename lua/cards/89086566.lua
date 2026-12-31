-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89086566, "Detonate", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Destroy as many \"Kuriboh\" and \"Kuriboh Tokens\" you control as possible, then destroy cards your opponent controls, up to the number of cards destroyed by this effect.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "kuriboh", "kuriboh tokens" }, isToken = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
