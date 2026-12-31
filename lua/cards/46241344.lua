-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46241344, "Brotherhood of the Fire Fist - Eagle", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Fire Formation\" Spell/Trap you control or in your GY; return it to the hand, then send 1 \"Fire Fist\" monster from your Deck to the GY.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "fire formation" }, kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "fire fist" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
