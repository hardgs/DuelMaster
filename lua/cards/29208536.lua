-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29208536, "Number 45: Crumble Logos the Prophet of Demolition", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can detach 1 Xyz Material from this card, then target 1 other face-up card on the field; while this monster is face-up on the field, that target has its effects negated.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { faceUp = true, excludeSelf = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
