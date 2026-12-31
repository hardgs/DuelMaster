-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(44968459, "Silent Burning", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During the Battle Phase, if you control a \"Silent Magician\" monster, and have more cards in your hand than your opponent: Each player draws until they have 6 cards in their hand. This card's activation and effect cannot be negated.",
    condition = function(g) return #kit.candidates({ t = "cards", who = "me", where = "field", filter = { names = { "silent magician" }, kind = "monster" } }, g) > 0 end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your Graveyard; add 1 \"Silent Magician\" monster from your Deck to your hand.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "silent magician" }, kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
