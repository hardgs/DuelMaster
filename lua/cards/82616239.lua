-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(82616239, "Light Water Dragon", function(c)
  c:ignition{
    range = { "grave" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "(This card is always treated as \"Water Dragon\".)\nYou can banish this card you control; Special Summon 3 Level 5 or lower Dinosaur monsters (WATER or WIND) from your Deck in Defense Position (but their effects are negated), also you cannot Special Summon from the Extra Deck for the rest of this turn,",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Dinosaur", attribute = "WATER", kind = "monster", levelMax = 5 }, n = { min = 3, max = 3 } }, pos = "defense" })
    end,
  }
end)
