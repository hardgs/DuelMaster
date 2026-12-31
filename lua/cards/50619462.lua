-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50619462, "Cattle Call", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 face-up monster you control to the Graveyard, whose original Type is Beast, Beast-Warrior, or Winged Beast; Special Summon 1 monster from your Extra Deck with the same original Type, but it cannot attack, its effects are negated, also it is destroyed during the End Phase.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
