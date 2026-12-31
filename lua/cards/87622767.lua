-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(87622767, "Final Psychic Ogre", function(c)
  c:ignition{
    range = { "grave" },
    description = "If this card destroys an opponent's monster by battle, you can pay 800 Life Points to select 1 Psychic-Type monster in your Graveyard, and add it to your hand.",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
