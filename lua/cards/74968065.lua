-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74968065, "Hecatrice", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard this card to the GY; add 1 \"Valhalla, Hall of the Fallen\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "valhalla, hall of the fallen" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
