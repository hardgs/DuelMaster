-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69087397, "Floowandereeze and the Advent of Adventure", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 1 Winged Beast monster from your hand or face-up field; add 1 \"Floowandereeze\" monster or \"Floowandereeze\" Field Spell from your Deck to your hand, then gain 500 LP.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "floowandereeze" }, kind = "spell", isFieldSpell = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
