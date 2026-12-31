-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29146185, "World of Prophecy", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "When this card is Special Summoned by the effect of a Spellcaster-Type monster or a \"Spellbook\" Spell Card: You can target 2 \"Spellbook\" Spell Cards in your Graveyard; add those targets to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { names = { "spellbook" }, kind = "spell" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "hand" },
    description = "When you add card(s) to your hand by this effect: You can reveal 4 \"Spellbook\" Spell Cards with different names in your hand; destroy all other cards on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
