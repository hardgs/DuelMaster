-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55758589, "Photon Wyvern", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card is Normal or Flip Summoned: Destroy all Set cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { faceUp = false }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
