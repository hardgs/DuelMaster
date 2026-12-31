-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74218258, "The Weather Rainbowed Canvas", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "You can only control 1 \"The Weather Rainbowed Canvas\". \"The Weather\" Effect Monsters in your Main Monster Zones of this card's column and its adjacent columns gain this effect.\n\u{25cf} If your opponent controls a monster (Quick Effect): You can banish this card; Special Summon 1 \"The Weather\" monster with",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "the weather" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
