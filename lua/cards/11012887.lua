-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(11012887, "Jurrac Guaiba", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle: You can Special Summon 1 \"Jurrac\" monster with 1700 or less ATK from your Deck, but it cannot declare an attack this turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "jurrac" }, kind = "monster", atkMax = 1700 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
