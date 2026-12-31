-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(423705, "Gearfried the Iron Knight", function(c)
  c:ignition{
    range = { "monster" },
    description = "If either player equips an Equip Card(s) to this card: Destroy that Equip Card(s).",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
