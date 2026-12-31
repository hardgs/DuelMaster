-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66973070, "Dreadscythe Harvester", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 Insect-Type monster to have this card gain 500 ATK until the end of the turn.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { race = "Insect", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
