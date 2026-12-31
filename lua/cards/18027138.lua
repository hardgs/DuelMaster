-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(18027138, "Hippo Carnival", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Special Summon 3 \"Hippo Tokens\" (Beast-Type/EARTH/Level 1/ATK 0/DEF 0), but they cannot be Tributed. You cannot Special Summon monsters from the Extra Deck while a \"Hippo Token\" is in a Monster Zone. For the rest of this turn after this card resolves, monsters your opponent controls cannot target mo",
    operation = function(g)
      kit.op(g, { op = "token", count = 3, name = "Hippo Tokens", atk = 0, def = 0, level = 1, attribute = "EARTH" })
    end,
  }
end)
