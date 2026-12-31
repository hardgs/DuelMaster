-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41197012, "Red Carpet", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If a Dragon-Type Synchro Monster is on the field: Target up to 2 \"Resonator\" monsters in your Graveyard; Special Summon them.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 2 }, where = "grave", who = "me", filter = { names = { "resonator" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
