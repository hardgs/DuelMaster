-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(97534104, "Mystic Potato", function(c)
  c:ignition{
    range = { "monster" },
    description = "If this card on the field is destroyed by card effect and sent to the GY: You can Special Summon 1 DARK monster with 1500 or less ATK from your Deck in Attack Position, except \"Mystic Potato\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { attribute = "DARK", kind = "monster", atkMax = 1500 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
