-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(645794, "Majespecter Toad - Ogama", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal or Special Summoned: You can Set 1 \"Majespecter\" Spell/Trap Card directly from your Deck, but it cannot activate this turn.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "majespecter" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Cannot be targeted or destroyed by your opponent's card effects.",
    props = { "cannot_be_targeted" },
  }
end)
