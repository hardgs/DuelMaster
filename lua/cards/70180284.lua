-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70180284, "Secret Six Samurai - Doji", function(c)
  c:ignition{
    range = { "monster" },
    description = "When another \"Six Samurai\" monster is Normal or Special Summoned to your field (except during the Damage Step): You can send 1 \"Six Samurai\" card from your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "six samurai" } }, n = { min = 1, max = 1 } } })
    end,
  }
  c:ignition{
    range = { "grave" },
    description = "If exactly 1 \"Six Samurai\" monster you control (and no other cards) would be destroyed by card effect, you can banish this card from your GY instead.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
