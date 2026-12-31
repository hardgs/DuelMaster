-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32491822, "Hamon, Lord of Striking Thunder", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle and sends it to the Graveyard: Inflict 1000 damage to your opponent.",
    operation = function(g)
      kit.op(g, { op = "damage", n = 1000, who = "opponent" })
    end,
  }
end)
