-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80186010, "Destroyersaurus", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard this card to the Graveyard; add 1 \"Jurassic World\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "jurassic world" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
