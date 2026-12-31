-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47658964, "Searing Fire Wall", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Banish any number of \"Laval\" monsters from your Graveyard; Special Summon an equal number of \"Laval Tokens\" (Pyro-Type/FIRE/Level 1/ATK 0/DEF 0) in Defense Position.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { names = { "laval" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "equal number of \"Laval Tokens", atk = 0, def = 0, level = 1, attribute = "FIRE", pos = "defense" })
    end,
  }
end)
