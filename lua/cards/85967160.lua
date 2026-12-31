-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85967160, "Aromage Bergamot", function(c)
  c:ignition{
    range = { "monster" },
    description = "While your LP is higher than your opponent's, if a Plant-Type monster you control attacks a Defense Position monster, inflict piercing battle damage to your opponent.",
    condition = function(g) return g:lp(g.player) > g:lp(g.opponent) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "if you gain LP: This card gains 1000 ATK and DEF until the end of your opponent's turn.",
    stat = { atk = 1000, def = 1000 },
  }
end)
