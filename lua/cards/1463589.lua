-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1463589, "Anti-GMX Final Experiment", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent activates a monster effect on the field (except during the Damage Step): You can excavate the top 5 cards of your Deck, then if you excavated a \"GMX\" card(s), negate that activated effect, also place all the excavated cards on the top or bottom of the Deck in any order.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isMonster() end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
