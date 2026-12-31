-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21347668, "Purrely Sleepy Memory", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "The next battle or effect damage you take this turn will become 0. You can also immediately apply the following effect.\n\u{25cf} Discard 1 card, and if you do, Special Summon 1 Level 1 \"Purrely\" monster from your Deck.\nA \"Purrely\" Xyz Monster that has this card as material gains the following effect.\n\u{25cf} Onc",
    operation = function(g)
      kit.op(g, { op = "discard", n = 1, filter = {} })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "purrely" }, kind = "monster", level = 1 }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
