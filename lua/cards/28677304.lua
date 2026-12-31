-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28677304, "Elemental HERO Dark Neos", function(c)
  c:ignition{
    range = { "monster" },
    description = "(You do not use \"Polymerization\".) If this card is not already targeting a monster with its effect: You can target 1 face-up Effect Monster on the field; while you control this face-up card, that target's effect on the field is negated.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", isEffect = true, faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
