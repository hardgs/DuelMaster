-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22147147, "Cyclone Blade", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Equip only to a \"Destiny HERO\" monster. At the end of the Damage Step, if the equipped monster attacked: Target 1 Spell/Trap Card on the field; destroy that target.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "both", filter = { kind = "spelltrap" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
