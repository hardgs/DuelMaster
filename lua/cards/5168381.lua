-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5168381, "Archfiend's Ghastly Glitch", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control a Fiend monster: Target 1 card on the field; destroy it, then, you can send 1 Fiend monster from your Deck to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { race = "Fiend", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
