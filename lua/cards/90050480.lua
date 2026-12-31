-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90050480, "Elemental HERO Cosmo Neos", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase: Shuffle this card into the Extra Deck, and if you do, destroy all cards your opponent controls.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
