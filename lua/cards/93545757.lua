-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93545757, "Aqua Leviathan @Marincess", function(c)
  c:continuous{
    range = { "monster" },
    description = "Monsters your opponent controls lose 1000 ATK.",
    stat = { atk = -1000 },
    appliesTo = function(g, t) return t.controller == g.opponent and kit.matches({ kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "hand" },
    description = "You can reveal this card in your hand; add 1 \"Marincess\" card from your Deck to your hand, except a Ritual Monster, then discard 1 card.",
    cost = function(g)
      g:reveal({ g.card })
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "marincess" } }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "ritual_summoned",
    description = "If this card is Ritual Summoned: You can return cards your opponent controls to the hand up to the number of \"Marincess\" Monster Cards you control.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
