-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99092624, "Blooming of the Darkest Rose", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon \"Rose Tokens\" (Plant/DARK/Level 2/ATK 800/DEF 800) in Defense Position to either field, up to the combined number of cards in the Field Zones and Field Spells in the GYs.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Rose Tokens", atk = 0, def = 0, level = 2, attribute = "DARK", pos = "defense" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is in your GY: You can target 1 \"Black Rose Dragon\", or 1 Plant monster, in your Monster Zone; banish it, and if you do, place this card on the bottom of the Deck. During the next Standby Phase, return that banished monster to the field.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "me", filter = { names = { "black rose dragon" }, race = "Dragon", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toDeck", sel = { t = "self", n = { min = 1, max = 99, all = true } }, pos = "bottom" })
    end,
  }
end)
