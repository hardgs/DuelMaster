-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72549351, "Dragonic Tactics", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Tribute 2 Dragon monsters; Special Summon 1 Level 8 Dragon monster from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 2, filter = { race = "Dragon", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", kind = "monster", level = 8 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
