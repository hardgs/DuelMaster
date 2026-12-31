-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26046205, "Vengeful Shinobi", function(c)
  c:ignition{
    range = { "monster" },
    description = "When this face-up Attack Position card is targeted for an attack: Draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
