-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(61345801, "Void Unleashing", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Reveal 1 \"Shaddoll\" card in your hand; add 2 \"Shaddoll\" cards from your Deck to your hand of different types (Monster, Spell, or Trap) from the revealed card and each other, then discard 1 card.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "shaddoll" } }, n = { min = 2, max = 2 } }, reveal = true })
      kit.op(g, { op = "discard", n = 1, filter = {} })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; add 1 \"Infernoid\" monster from your Deck or GY your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
