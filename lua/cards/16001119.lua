-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16001119, "Red Potan", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can target 1 \"Potan\" monster you control; treat it as a Tuner until the end of the next turn.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "potan" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster is Synchro Summoned while you control this monster: You can Special Summon 1 \"Potan\" monster from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "potan" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
