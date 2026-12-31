-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82422049, "Blessings for Gusto", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Target 2 \"Gusto\" monsters in your Graveyard, plus a third \"Gusto\" monster in your Graveyard; shuffle both of the first 2 targets into your Deck, then Special Summon the third target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "gusto" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
