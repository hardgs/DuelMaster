-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(37721209, "Levia-Dragon - Daedalus", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can send 1 face-up \"Umi\" you control to the GY; destroy all other cards on the field.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "umi" }, faceUp = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
