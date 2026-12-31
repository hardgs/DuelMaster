-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61411502, "Elemental Burst", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Tribute 1 each of WIND, WATER, FIRE, and EARTH monsters to activate this card. Destroy all cards on your opponent's side of the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
