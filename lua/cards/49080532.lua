-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(49080532, "Infernity Beetle", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "While you have no cards in your hand, you can Tribute this card to Special Summon up to 2 \"Infernity Beetle\" from your Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "infernity beetle" }, kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
