-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37421075, "Degen-Force", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Tribute 1 Level 4 or higher Dinosaur-Type monster; Special Summon 2 Level 3 or lower Reptile-Type monsters from your hand and/or Graveyard.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Dinosaur", kind = "monster", levelMin = 4 } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { race = "Reptile", kind = "monster", levelMax = 3 }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
