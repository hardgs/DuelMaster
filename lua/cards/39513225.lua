-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39513225, "Barian's Seventh Untopia", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Neither player can Special Summon from the Extra Deck more than 2 times per turn, except \"Number\" monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "number" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    description = "During your Main Phase: You can add 1 \"Umbral Horror\" monster from your Deck to your hand, then discard 1 card.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "umbral horror" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
end)
