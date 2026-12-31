-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97926515, "Emerging Emergency Rescute Rescue", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your LP is lower than your opponent's: Reveal 3 Beast monsters with 300 ATK and 100 DEF from your Deck, your opponent chooses 1 for you to add to your hand, and you shuffle the rest back into your Deck.",
    condition = function(g) return g:lp(g.player) < g:lp(g.opponent) end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
