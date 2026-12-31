-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(8608979, "Super Team Buddy Force Unite!", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Target 1 face-up monster on the field; Special Summon 1 monster from your hand or GY, with the same original Type as that monster's, but with a different original name.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 2,
    description = "If this card in its owner's Spell & Trap Zone is destroyed by an opponent's card effect: You can Set 1 \"Super Team Buddy Force Unite!\" directly from your Deck to your Spell & Trap Zone.",
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "deck", filter = { names = { "super team buddy force unite!" } }, n = { min = 1, max = 1 } } })
    end,
  }
end)
