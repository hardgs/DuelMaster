-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21887175, "Mekk-Knight Crusadia Avramax", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this Link Summoned card is on the field, your opponent cannot target this card with card effects, also their monsters cannot target monsters for attacks, except this one.",
    props = { "cannot_be_targeted" },
  }
  c:ignition{
    range = { "monster" },
    description = "If this Link Summoned card you control is sent to your GY by an opponent's card: You can shuffle 1 card on the field into the Deck.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
end)
