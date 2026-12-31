-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77656797, "Infernoble Knight Emperor Charles", function(c)
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If an Equip Card becomes equipped to a monster on the field, even during the Damage Step: You can destroy 1 card on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
