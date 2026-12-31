-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59120809, "Scareclaw Tri-Heart", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by the activated effects of Defense Position monsters.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if this card is in the Extra Monster Zone: You can target 1 Level 3 \"Scareclaw\" monster in your GY; Special Summon it, and if you do, add 1 \"Scareclaw\" monster from your Deck to your hand, also you cannot Special Summon monsters for the rest of this turn, except \"Scareclaw\" monsters.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "scareclaw" }, kind = "monster", level = 3 } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "scareclaw" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
