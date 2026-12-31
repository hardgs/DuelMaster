-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28577986, "Mermail Abyssocea", function(c)
  c:ignition{
    range = { "monster" },
    description = "You can target 1 \"Mermail\" monster you control; Special Summon any number of Level 4 or lower \"Mermail\" monsters from your Deck whose combined Levels are less than or equal to the Level of that monster, then send that monster to the Graveyard.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "mermail" }, kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "mermail" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "toGrave", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
