-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83675475, "Token Feastevil", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When a Token(s) is Special Summoned: Destroy as many Tokens on the field as possible, and if you do, inflict 300 damage to your opponent for each Token destroyed.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { isToken = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 300, who = "opponent" })
    end,
  }
end)
