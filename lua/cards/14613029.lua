-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14613029, "Morphtronic Mix-up", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control 2 or more face-up \"Morphtronic\" monsters, select 2 cards your opponent controls. Destroy 1 card of your opponent's choice from those 2.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
