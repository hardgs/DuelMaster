-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(46291010, "Psi-Beast", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    description = "When this card is Normal Summoned, you can remove from play 1 Psychic-Type monster from your Deck.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
