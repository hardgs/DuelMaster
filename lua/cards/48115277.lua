-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48115277, "Blockman", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute this card; Special Summon in Defense Position, a number of \"Block Tokens\" (Rock-Type/EARTH/Level 4/ATK 1000/DEF 1500) equal to the number of your turns this card has been face-up on your field.",
    cost = function(g)
      if kit.pay(g, { op = "tributeSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "block tokens" }, race = "Rock", attribute = "EARTH", kind = "monster", level = 4, faceUp = true, isToken = true }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
