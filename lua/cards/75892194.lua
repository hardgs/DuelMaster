-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(75892194, "Ancient Gear Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control no monsters, or all monsters you control are EARTH Machine monsters, you can Normal Summon this card without Tributing.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "monster", "hand" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a Spell/Trap Card or effect (Quick Effect): You can send to the GY, 1 Machine monster from your hand or face-up field, or 1 \"Ancient Gear Golem\" from your Deck; negate that effect.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) and g.chainLink.card ~= nil and g.chainLink.card:isSpell() end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
