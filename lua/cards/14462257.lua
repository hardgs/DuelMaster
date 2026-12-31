-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(14462257, "Ice Queen", function(c)
  c:ignition{
    range = { "grave" },
    description = "When this face-up card you control is destroyed and sent to your GY: You can target 1 Spell in your GY; add that target to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "spell" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
