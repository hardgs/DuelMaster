-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59464593, "Armed Dragon LV10", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can send 1 card from your hand to the GY; destroy all face-up monsters your opponent controls.",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = {} }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
