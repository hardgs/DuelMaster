-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67310848, "Dwarf Star Dragon Planeter", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase, if this card was Normal Summoned this turn: You can add 1 Level 7 LIGHT or DARK monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "LIGHT", kind = "monster", level = 7 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
