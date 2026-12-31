-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58419204, "Survival Instinct", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Banish any number of Dinosaur-Type monsters from your Graveyard; gain 400 Life Points for each Dinosaur-Type monster banished to activate this card.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Dinosaur", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "heal", n = 400, who = "me" })
    end,
  }
end)
