-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23969415, "Beta Evolution Pill - Ultranscendance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 2 monsters from your hand and/or field, including a Dinosaur monster; Special Summon 1 Level 5 or higher Dinosaur monster from your Deck or Extra Deck, with an equal or higher ATK than the total ATK of those Tributed monsters, also for the rest of this turn after this card resolves, you cann",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 2, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { race = "Dinosaur", kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
