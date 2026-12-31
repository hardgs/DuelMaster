-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95602345, "Kairyu-Shin's Dark Reef", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 face-up \"Umi\" you control to the GY; Special Summon up to 2 monsters with different names from your hand and/or Deck, that mention \"Umi\" or are WATER Normal Monsters, in Defense Position, then if your opponent controls a monster, you can Special Summon any number of Level 6 or lower WATER Nor",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "umi" }, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "umi" }, attribute = "WATER", kind = "monster" }, n = { min = 2, max = 2 } }, pos = "defense" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { attribute = "WATER", kind = "monster", levelMax = 6 }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
