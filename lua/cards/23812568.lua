-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23812568, "Additional Mirror Level 7", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "If a Level 7 monster(s) is Special Summoned to your field: Send 2 \"Additional Mirror Level 7\" from your hand and/or Deck to the GY, then target 1 of those monsters; Special Summon 2 monsters with the same name as that target from your Deck, then take damage equal to their combined original ATK, also",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
