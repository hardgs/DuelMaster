-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32207100, "A Major Upset", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 face-up Attack Position Level 2 or lower monster you control; return all Level 7 or higher Special Summoned monsters to the hand.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster", levelMax = 2, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", levelMin = 7 }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
