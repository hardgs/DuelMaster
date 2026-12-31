-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77778835, "Hysteric Party", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by discarding 1 card; Special Summon as many copies of \"Harpie Lady\" as possible from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "harpie lady" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When this face-up card leaves the field, destroy those monsters.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
