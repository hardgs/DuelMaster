-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(69757518, "Number C5: Chaos Chimera Dragon", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card gains 1000 ATK for each Xyz Material attached to it.",
    stat = { atk = function(g, t) return 1000 * #kit.candidates({ t = "cards", who = "both", where = "field", filter = { isXyz = true } }, g) end },
  }
  c:trigger{
    range = { "monster", "spell", "field" },
    speed = 1,
    event = "battle_end",
    description = "At the end of the Battle Phase: You can pay half your Life Points, then target 2 cards in any Graveyard(s); place 1 of them on the top of the Deck, and if you do, attach the other to this card as an Xyz Material.",
    cost = function(g)
      if kit.pay(g, { op = "payLpHalf" }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "grave", who = "both", filter = {} })
    end,
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "top" })
    end,
  }
end)
