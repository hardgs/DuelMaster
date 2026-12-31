-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72664875, "Crimson Nova Trinity the Dark Cubic Lord", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be targeted, or destroyed by, your opponent's card effects.",
    props = { "cannot_be_targeted" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "When this card declares an attack: Halve your opponent's LP.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_destroyed",
    description = "When this card destroys a monster by battle: You can activate this effect; this card can make a second attack during this Battle Phase.",
    condition = function(g) return kit.self_ok(g, "by") end,
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "event", n = { min = 1, max = 99, all = true } }, prop = "attack_twice", dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If you take effect damage: Inflict damage to your opponent equal to the damage you took.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
