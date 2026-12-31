-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81471108, "ZW - Tornado Bringer", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can target 1 \"Utopia\" monster you control; equip this monster from your hand or your side of the field to that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "utopia" }, kind = "monster" } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "It gains 1300 ATK.",
    stat = { atk = 1300 },
  }
  c:ignition{
    range = { "spell", "field" },
    description = "While this card is equipped to a monster, your opponent cannot target that monster with card effects.",
    condition = function(g) return g:flag(g.card, "equip") ~= nil end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If a monster equipped with this card would be destroyed by battle, destroy this card instead.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
