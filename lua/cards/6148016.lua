-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6148016, "Geargiagear", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 2 \"Geargiano\" monsters from your Deck and increase their Levels by 1.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "geargiano" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
