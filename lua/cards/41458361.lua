-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41458361, "Adamancipator Luminous", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "link_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Link Summoned, or a monster(s) is Special Summoned to a zone(s) this card points to: You can target 1 monster in your face-up field or GY; Special Summon 1 \"Dwimmered Stone Token\" (Rock/LIGHT/ATK 0/DEF 0) with the same Level as that monster.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Dwimmered Stone", atk = 0, def = 0, level = 1, attribute = "LIGHT" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When an effect of another monster on the field is activated (Quick Effect): You can place that monster on top of the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "event", n = { min = 1, max = 99, all = true } }, pos = "top" })
    end,
  }
end)
