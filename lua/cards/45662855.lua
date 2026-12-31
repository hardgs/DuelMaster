-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45662855, "Gem-Knight Iolite", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "This card is treated as a Normal Monster while face-up on the field or in the Graveyard. While this card is face-up on the field, you can Normal Summon it to have it become an Effect Monster with this effect.\n\u{25cf} Once per turn: You can banish 1 \"Gem-\" monster from your Graveyard to target 1 \"Gem-Knigh",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "grave", filter = { names = { "gem-", "gem-knight" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "toHand", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
