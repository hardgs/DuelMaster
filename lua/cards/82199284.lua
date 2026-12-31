-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82199284, "Mist Valley Falcon", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card cannot declare an attack unless you return 1 card you control to the hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
