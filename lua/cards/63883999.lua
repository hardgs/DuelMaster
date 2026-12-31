-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(63883999, "Archfiend Palabyrinth", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "All Fiend-Type monsters you control gain 500 ATK. You can target 1 \"Archfiend\" monster you control; banish 1 other Fiend-Type monster you control, and if you do, Special Summon from your hand, Deck, or Graveyard, 1 \"Archfiend\" monster with same Level as the targeted monster.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "archfiend" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Fiend", kind = "monster", excludeSelf = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
