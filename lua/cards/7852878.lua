-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7852878, "Three Thousand Needles", function(c)
  c:ignition{
    range = { "monster" },
    description = "At the end of the Damage Step, if this Defense Position card was attacked by a monster whose ATK is lower than this card's DEF: Destroy the attacking monster.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
