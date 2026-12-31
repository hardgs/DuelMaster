-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75622824, "Tricky Spell 4", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Send 1 face-up \"The Tricky\" you control to the Graveyard; Special Summon \"Tricky Tokens\" (Spellcaster-Type/WIND/Level 5/ATK 2000/DEF 1200) in Defense Position, equal to the number of monsters your opponent controls. \"Tricky Tokens\" cannot declare an attack.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "the tricky" }, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Tricky Tokens", atk = 0, def = 0, level = 5, attribute = "WIND", pos = "defense" })
    end,
  }
end)
