-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(66403530, "Topologic Zeroboros", function(c)
  c:ignition{
    range = { "monster" },
    description = "If another monster is Special Summoned to a zone a Link Monster points to, while this monster is on the field: Banish all cards on the field.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
