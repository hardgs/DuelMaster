-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(5148778, "Starving Venom Wing Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "1 Fusion Monster + 1 \"Clear Wing\" monster\nOnce per turn, if your opponent Special Summons a monster(s) face-up (except during the Damage Step): You can target 1 of them; this card gains ATK equal to that monster's ATK, and if it does, that monster's effects are negated.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "field", who = "both", filter = {} })
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when another card or their effect is activated on the field (Quick Effect): You can destroy 1 card on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
