-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22431243, "Ultra Evolution Pill", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Tribute 1 Reptile monster; Special Summon 1 Dinosaur monster from your hand.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Reptile", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Dinosaur", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
