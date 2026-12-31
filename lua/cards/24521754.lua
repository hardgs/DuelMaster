-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24521754, "Goldilocks the Battle Landscaper", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Normal or Special Summoned to a zone that is not the center Main Monster Zone, destroy this card.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 3000 ATK while in the center Main Monster Zone.",
    stat = { atk = 3000 },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can choose 1 of your unused Main Monster Zones; move this card from your Main Monster Zone to that zone, then destroy all other cards in the column of the zone this card was in, the column of the zone this card has moved to, and all columns in between.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { excludeSelf = true }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
