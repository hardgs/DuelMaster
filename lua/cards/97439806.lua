-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97439806, "Fabled Kushano", function(c)
  c:ignition{
    range = { "grave" },
    description = "If this card is in your GY: You can discard 1 \"Fabled\" monster to the GY, except \"Fabled Kushano\"; add this card to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "fabled" }, kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
