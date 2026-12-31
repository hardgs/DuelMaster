-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82324105, "Limit Impulse", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Send 2 cards from your hand to the GY; Special Summon 2 \"Soul Tokens\" (Fiend/DARK/Level 1/ATK 0/DEF 0). They cannot be Tributed except for a Tribute Summon.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 2, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Soul Tokens", atk = 0, def = 0, level = 1, attribute = "DARK" })
    end,
  }
end)
