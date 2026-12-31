-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80908502, "Elemental HERO Captain Gold", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard this card to the Graveyard; add 1 \"Skyscraper\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "skyscraper" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If \"Skyscraper\" is not face-up on the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
