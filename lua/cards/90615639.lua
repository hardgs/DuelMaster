-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90615639, "Time Dimension Hole", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Shuffle your Deck, then excavate the top card of your Deck, and if it is a monster that can be Normal Summoned/Set, Special Summon it. If it wasn't, or couldn't be Special Summoned, place it on the top or bottom of the Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
