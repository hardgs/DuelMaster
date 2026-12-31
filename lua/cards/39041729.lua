-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39041729, "Spacetime Transcendence", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Banish 2 or more Dinosaur monsters from your GY; Special Summon 1 Dinosaur monster from your hand or GY whose Level equals the total Levels of those banished monsters, but it cannot attack this turn.",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 2, filter = { race = "Dinosaur", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished", "hand" }, filter = { race = "Dinosaur", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
