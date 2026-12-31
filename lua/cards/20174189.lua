-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20174189, "Naturia Bamboo Shoot", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "tribute_summoned",
    mandatory = true,
    description = "If this card is Tribute Summoned by Tributing a \"Naturia\" monster, while this card remains face-up on the field, your opponent cannot activate Spell or Trap Cards.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
