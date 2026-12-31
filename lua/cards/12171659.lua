-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12171659, "Zeradias, Herald of Heaven", function(c)
  c:ignition{
    range = { "hand" },
    description = "You can discard this card to the GY; add 1 \"The Sanctuary in the Sky\" from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "discardSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "the sanctuary in the sky" } }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "If \"The Sanctuary in the Sky\" is not on the field, destroy this card.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
