-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4280258, "Apollousa, Bow of the Goddess", function(c)
  c:quick{
    range = { "monster" },
    speed = 2,
    description = "Once per Chain, when your opponent activates a monster effect (Quick Effect): You can make this card lose exactly 800 ATK, and if you do, negate the activation.",
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
end)
