-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21677871, "Gold Pride - Start Your Engines!", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If your opponent Normal or Special Summons a monster(s): Target 1 of those monsters; reveal 3 \"Gold Pride\" monsters from your Deck, your opponent randomly picks 1 for you to Special Summon, shuffle the rest into your Deck, then destroy the targeted monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
