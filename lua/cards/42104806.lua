-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42104806, "Revelation of Hope", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 face-up Level 8 Dragon monster you control to the GY; Special Summon 1 Rank 8 Dragon Xyz Monster from your Extra Deck (this is treated as an Xyz Summon).",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { race = "Dragon", kind = "monster", level = 8, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { race = "Dragon", kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
