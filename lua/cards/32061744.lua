-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32061744, "Wattkeeper", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 Level 4 or lower \"Watt\" monster in your Graveyard. Special Summon that monster from the Graveyard. Destroy it during the End Phase.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
