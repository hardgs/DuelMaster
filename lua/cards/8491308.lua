-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8491308, "Sky Striker Ace - Hayate", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack directly.",
    props = { "direct_attack" },
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "After damage calculation, if this card battled: You can send 1 \"Sky Striker\" card from your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "sky striker" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
