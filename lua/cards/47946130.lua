-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47946130, "Gouki The Giant Ogre", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, and is unaffected by the activated effects of your opponent's monsters with ATK less than or equal to this card.",
    props = { "indestructible_battle" },
  }
  c:quick{
    range = { "monster" },
    speed = 3,
    description = "When your opponent activates a card or effect that targets this card, and/or a monster(s) this card points to (Quick Effect): You can make this card lose exactly 500 ATK, and if you do, negate the activation.",
    condition = function(g) return (g.chainLink ~= nil and g.chainLink.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if this card's current ATK is different from its original ATK (Quick Effect): You can make this card gain 1000 ATK until the end of this turn.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
