-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60953949, "Ancient Gear Box", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is added from the Deck or Graveyard to your hand, except by drawing it: You can add 1 EARTH Machine-Type monster with 500 ATK and/or DEF from your Deck to your hand, except \"Ancient Gear Box\".",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Machine", attribute = "EARTH", kind = "monster", atk = 500 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
