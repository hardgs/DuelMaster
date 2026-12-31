-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47611119, "Gem-Knight Lady Lapis Lazuli", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can send 1 \"Gem-Knight\" monster from your Main Deck or Extra Deck to the Graveyard, and if you do, inflict 500 damage to your opponent for each Special Summoned monster on the field.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { names = { "gem-knight" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damage", n = 500, who = "opponent" })
    end,
  }
end)
