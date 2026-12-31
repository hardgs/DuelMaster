-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22093873, "Masked HERO Divine Wind", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
