-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90407382, "The Kick Man", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned, you can equip 1 appropriate Equip Spell Card from your Graveyard to this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
