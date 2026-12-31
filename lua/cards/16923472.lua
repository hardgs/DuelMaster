-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16923472, "Wind-Up Hunter", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 face-up \"Wind-Up\" monster, except \"Wind-Up Hunter\"; send 1 random card from your opponent's hand to the Graveyard.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "wind-up" }, kind = "monster", faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "opponent", where = "hand", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
