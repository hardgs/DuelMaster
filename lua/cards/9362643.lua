-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9362643, "The Bright Lights of Raise Moon", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Special Summon 1 \"Raise Moon\" Xyz Monster from your Extra Deck, and if you do, attach this card to it, then you can shuffle all \"Raise Moon\" cards from your GY into the Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { names = { "raise moon" }, kind = "monster", isXyz = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = { names = { "raise moon" } }, n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; draw 1 card. You cannot add cards from the Main Deck to your hand during the Duel you activate either of this card's effects, except by drawing them.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
