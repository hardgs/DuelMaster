-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53466722, "First of the Dragonlords", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, and is unaffected by other monsters' effects.",
    props = { "indestructible_battle" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once, while face-up on the field, when a Spell/Trap Card or effect is activated (Quick Effect): You can destroy all Spells and Traps on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
