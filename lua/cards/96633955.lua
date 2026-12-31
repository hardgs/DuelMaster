-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96633955, "Swordsoul Supreme Sovereign - Chengying", function(c)
  c:continuous{
    range = { "monster" },
    description = "For each banished card, this card gains 100 ATK/DEF and monsters your opponent controls lose 100 ATK/DEF.",
    stat = { atk = -100, def = -100 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card would be destroyed by card effect, you can banish 1 card from your GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "banished",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If a card(s) is banished (except during the Damage Step): You can banish 1 card each from both your opponent's field and GY.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "opponent", where = "grave", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
