-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(29284413, "Joker's Knight", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send 1 \"Queen's Knight\", \"King's Knight\", or \"Jack's Knight\" from your Deck to the GY; Special Summon this card from your hand, and if you do, this card's name becomes the sent monster's name until the End Phase.",
    condition = function(g) return g:freeMonsterZones(g.player) > 0 end,
    operation = function(g)
      if g:freeMonsterZones(g.player) > 0 then g:specialSummon(g.card, { position = "attack" }) end
    end,
  }
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase, if this card is in your GY: You can target 1 other LIGHT Warrior monster in your GY; shuffle it into the Deck, and if you do, add this card to your hand.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "me", filter = { race = "Warrior", attribute = "LIGHT", kind = "monster", excludeSelf = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "shuffle" })
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
