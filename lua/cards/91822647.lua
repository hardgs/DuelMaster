-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91822647, "Whirlwind of Gusto", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you control no monsters: Target 2 \"Gusto\" monsters in your Graveyard; shuffle both targets into the Deck, then Special Summon 1 \"Gusto\" monster with 1000 or less DEF from your Deck.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gusto" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "gusto" }, kind = "monster", defMax = 1000 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
