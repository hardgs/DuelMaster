-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(39672388, "Evolsaur Darwino", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned by the effect of an \"Evoltile\" monster: You can target 1 face-up monster on the field; increase that target's Level by up to 2.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
