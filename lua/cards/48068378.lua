-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48068378, "Link Devotee", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: For the rest of this turn, you cannot Link Summon Link-3 or higher Link Monsters.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "extraSummon", kind = "link", sel = { t = "search", who = "me", where = "extra", filter = { kind = "monster", isLink = true }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this co-linked card is Tributed: You can Special Summon 2 \"Link Tokens\" (Cyberse/LIGHT/Level 1/ATK 0/DEF 0).",
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Link Tokens", atk = 0, def = 0, level = 1, attribute = "LIGHT" })
    end,
  }
end)
