-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26822796, "The Monarchs Awaken", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If you have no cards in your Extra Deck: Target 1 face-up Tribute Summoned monster you control; its effects are negated, also it is unaffected by the effects of cards other than this card.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
