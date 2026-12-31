-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(36378213, "Ambulanceroid", function(c)
  c:ignition{
    range = { "grave" },
    description = "When a \"roid\" monster is added from your Graveyard to your hand, you can Special Summon that monster.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
