-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69243722, "Gem-Knight Emerald", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can banish this face-up card you control and 1 face-up Normal Monster you control to target 1 \"Gem-Knight\" Fusion Monster in your Graveyard; Special Summon it from the Graveyard.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gem-knight" }, kind = "monster", isFusion = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
