-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(83723605, "Marincess Circulation", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 WATER Link Monster you control; return it to the Extra Deck, and if you do, Special Summon 1 \"Marincess\" Link Monster from your Extra Deck with the same Link Rating but a different name, but it cannot attack directly or be destroyed by battle this turn. (This is treated as a Link Summon.) I",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { attribute = "WATER", kind = "monster", isLink = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "marincess" }, kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
