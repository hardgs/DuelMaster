-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6636319, "Evil\u{2605}Twin Ki-sikil Deal", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "You can only Link Summon \"Evil\u{2605}Twin Ki-sikil Deal\" once per turn. You can send 1 \"Lil-la\" monster from your Deck or Extra Deck to the GY; apply this effect this turn.\n\u{25cf} Each time your opponent activates a card or effect in response to your \"Ki-sikil\" or \"Lil-la\" monster effect activation, draw 1 car",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { names = { "lil-la" }, kind = "monster" }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
