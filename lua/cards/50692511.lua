-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50692511, "Raidraptor - Call", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Target 1 \"Raidraptor\" monster you control; Special Summon 1 monster with the same name as that monster on the field from your hand or Deck in Defense Position. You cannot Special Summon monsters during the turn you activate this card, except \"Raidraptor\" monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "raidraptor" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
    end,
  }
end)
