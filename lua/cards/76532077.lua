-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76532077, "Bottomless Shifting Sand", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "At the end of your opponent's turn, destroy the face-up monster(s) with the highest ATK on the field. During your own Standby Phase, if you have 4 or less cards in your hand, this card is destroyed.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
