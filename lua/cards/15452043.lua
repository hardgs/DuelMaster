-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(15452043, "Performapal Sword Fish", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    mandatory = true,
    description = "If this card is Normal or Special Summoned: All monsters your opponent currently controls lose 600 ATK and DEF.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -600, dur = "end_turn" })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "If you Special Summon a monster(s) while you control this card: All monsters your opponent currently controls lose 600 ATK and DEF.",
    stat = { atk = -600, def = -600 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster" }, t, g) end,
  }
end)
