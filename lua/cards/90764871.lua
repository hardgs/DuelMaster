-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90764871, "Archfiend Strategy", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Fiend monsters in the Extra Monster Zone(s) gain 1000 ATK. You can activate 1 of these effects; \u{25cf} Banish 1 Fiend monster or 1 \"Archfiend\" card from your hand or GY; add 1 \"Archfiend\" card from your Deck to your hand, except a Field Spell.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = { "grave", "hand" }, filter = { names = { "archfiend" }, race = "Fiend", kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "archfiend" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
