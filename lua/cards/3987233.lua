-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3987233, "Missus Radiant", function(c)
  c:continuous{
    range = { "monster" },
    description = "All EARTH monsters on the field gain 500 ATK and DEF, also all WIND monsters on the field lose 400 ATK and DEF.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return kit.matches({ attribute = "EARTH", kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "grave" },
    speed = 1,
    event = "battle_destroyed",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is destroyed by battle or card effect: You can target 1 EARTH monster in your GY; add it to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { attribute = "EARTH", kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
