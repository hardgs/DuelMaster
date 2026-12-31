-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73240432, "Edge Imp Cotton Eater", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "All Fusion Monsters you control gain 300 ATK.",
    stat = { atk = 300 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster", isFusion = true }, t, g) end,
  }
  c:ignition{
    range = { "spell", "field" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if a \"Frightfur\" Fusion Monster(s) is Fusion Summoned to your field (except during the Damage Step): You can draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can inflict 200 damage to your opponent for each \"Frightfur\" monster in your GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "damage", n = 200, who = "opponent" })
    end,
  }
end)
