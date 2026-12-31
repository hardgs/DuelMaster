-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69461394, "Ally of Justice Field Marshal", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this card attacks a face-down Defense Position monster, destroys it by battle, and sends it to the Graveyard, draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
