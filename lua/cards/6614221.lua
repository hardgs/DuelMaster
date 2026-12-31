-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6614221, "Fog King", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can Tribute 1 monster, or no monsters, to Normal Summon (but not Set) this card.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
