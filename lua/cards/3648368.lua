-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3648368, "Ally of Justice Searcher", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Once per turn, you can discard 1 card to select 1 face-down Defense Position monster your opponent controls and change it to face-up Attack Position. Flip Effects are not activated at this time.",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = { kind = "monster", faceUp = false } })
    end,
  }
end)
