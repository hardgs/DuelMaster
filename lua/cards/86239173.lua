-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86239173, "Horned Saurus", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack directly the turn it is Special Summoned.",
    props = { "direct_attack" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    description = "If this card is Fusion Summoned: You can place 1 Field Spell from your Deck or GY face-up in your Field Zone.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase, you can: Immediately after this effect resolves, Normal Summon 1 Dinosaur or Dragon monster.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
