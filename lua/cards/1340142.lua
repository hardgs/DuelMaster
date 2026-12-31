-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(1340142, "Varar, Vaalmonican Concord", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by card effects, except \"Vaalmonica\" cards, while you have 6 or more Resonance Counters on your field.",
    props = { "indestructible_effect" },
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your opponent would Special Summon a monster(s), if you have 3+ Resonance Counters on your field (Quick Effect): You can negate the Special Summon, and if you do, destroy that monster(s), then remove 3 Resonance Counters from your field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "counter", mode = "remove", kind = "Resonance", n = 3, sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
