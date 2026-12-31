-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59094601, "The Revived Sky God", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "The activation of this card, or its effects, cannot be negated, nor can its effects be negated. Special Summon 1 \"Slifer the Sky Dragon\" from your GY, then each player draws until they have 6 cards in their hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "slifer the sky dragon" }, race = "Dragon", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can banish this card from your GY; place 1 \"Monster Reborn\" from your Deck or GY on top of your Deck, then, if a Divine-Beast monster is in your GY, draw 1 card.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "grave", filter = { names = { "monster reborn" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "top" })
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
