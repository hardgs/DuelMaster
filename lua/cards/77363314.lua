-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77363314, "Krystal Dragon", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your Battle Step, if this card battled this turn: You can add 1 Level 8 Dragon-Type monster from your Deck to your hand.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dragon", kind = "monster", level = 8 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
