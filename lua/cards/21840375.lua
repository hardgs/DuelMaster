-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21840375, "Hidden Spellbook", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "During your turn: Target 2 Spell Cards in your Graveyard; shuffle those targets into the Deck.",
    condition = function(g) return g.isMyTurn end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "spell" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
end)
