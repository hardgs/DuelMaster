-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24232799, "Storagepod", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle while a monster Special Summoned from the GY is on the field.",
    props = { "indestructible_battle" },
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a monster(s) is Special Summoned from the hand while this monster is on the field (except during the Damage Step): You can target 1 card you control and 1 card your opponent controls; destroy them.",
    condition = function(g) return true end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "opponent", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
