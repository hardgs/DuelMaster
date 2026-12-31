-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7511613, "Ryzeal Duo Drive", function(c)
  c:continuous{
    range = { "monster" },
    description = "For each material this card has, monsters you control gain 100 ATK and monsters your opponent controls lose 100 ATK.",
    stat = { atk = 100 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "special_summoned",
    description = "If this card is Special Summoned: You can attach 1 \"Ryzeal\" monster from your GY to this card as material.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    description = "During your Main Phase: You can detach 2 materials from a monster(s) you control, and if you do, add 2 \"Ryzeal\" cards with different names from your Deck to your hand.",
    condition = function(g) return g.isMyTurn and g.isMainPhase and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ryzeal" } }, n = { min = 2, max = 2 } }, reveal = true })
    end,
  }
end)
