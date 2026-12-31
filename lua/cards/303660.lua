-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(303660, "Amplifier", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to \"Jinzo\".",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = { names = { "jinzo" } } })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "While this card is equipped, the equipped monster's effect does not negate the effects of its controller's Trap Cards.",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "trap" }, n = { min = 1, max = 1 } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is removed from the field, destroy the equipped monster. This card's activation and effect cannot be negated.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
