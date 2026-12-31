-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(76815942, "Lyrilusc - Independent Nightingale", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "fusion_summoned",
    description = "If this card is Fusion Summoned using an Xyz Monster on the field as Fusion Material whose original name includes \"Lyrilusc\": You can increase this card's Level by the number of Xyz Materials that monster(s) had.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Unaffected by other cards' effects.",
    props = { "indestructible_effect" },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can inflict damage to your opponent equal to this card's Level x 500.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "level", mult = 500 })
    end,
  }
end)
