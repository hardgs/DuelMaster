-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72332074, "Super Quantal Alphan Spike", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you control 3 or more \"Super Quantum\" monsters with different names: Shuffle as many cards your opponent controls as possible into the Deck, then your opponent Special Summons 1 monster from their Extra Deck, ignoring its Summoning conditions.",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "opponent", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 1,
    description = "You can banish this card and 1 \"Super Quantal Fairy Alphan\" from your Graveyard; activate 1 \"Super Quantal Mech Ship Magnacarrier\" from your Deck.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
