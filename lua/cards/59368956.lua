-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59368956, "Deskbot 002", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can add 1 \"Deskbot\" card from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "deskbot" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "All Machine-Type monsters you control gain 500 ATK and DEF, except this card.",
    stat = { atk = 500, def = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Machine", kind = "monster" }, t, g) end,
  }
end)
