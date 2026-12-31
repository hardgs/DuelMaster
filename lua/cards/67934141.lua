-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67934141, "Ultimate Baseball Kid", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 1000 ATK for each face-up FIRE monster on the field, except this card.",
    stat = { atk = function(g, t) return 1000 * #kit.candidates({ t = "cards", who = "both", where = "monster", filter = { attribute = "FIRE", kind = "monster", faceUp = true } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    description = "You can send 1 other face-up FIRE monster you control to the Graveyard; inflict 500 damage to your opponent.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { attribute = "FIRE", kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
