-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(32104431, "Destruction Sword Memories", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Discard 1 \"Destruction Sword\" card; Special Summon 1 \"Buster Blader\" monster from the Deck.",
    cost = function(g)
      if kit.pay(g, { op = "discard", n = 1, filter = { names = { "destruction sword" } } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "buster blader" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "You can banish this card from your Graveyard; Fusion Summon 1 \"Buster Blader, the Dragon Destroyer Swordsman\" from your Extra Deck, by banishing Fusion Materials listed on it from your Graveyard.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
