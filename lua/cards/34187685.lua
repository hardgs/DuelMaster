-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34187685, "Double Attack", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Discard 1 Monster Card from your hand to the Graveyard. Select 1 monster on your side of the field with a lower Level than the discarded monster. The selected monster can attack twice this turn.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { kind = "monster" } })
    end,
  }
end)
