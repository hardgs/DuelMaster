-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53087962, "Ursarctic Septentrion", function(c)
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If your opponent Special Summons a monster(s) (except during the Damage Step): You can add 1 \"Ursarctic\" card from your Deck to your hand.",
    condition = function(g) return (g.event.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "ursarctic" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
