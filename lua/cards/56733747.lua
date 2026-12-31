-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56733747, "Elemental HERO Shining Neos Wingman", function(c)
  c:continuous{
    range = { "monster" },
    description = "Gains 300 ATK for each monster in your GY, also cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can destroy cards your opponent controls up to the number of different Attributes among the monsters on the field.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card destroys a monster by battle: Inflict damage to your opponent equal to that monster's original ATK.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
