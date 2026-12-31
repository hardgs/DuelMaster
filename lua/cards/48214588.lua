-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(48214588, "Rookie Fur Hire", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Tribute 1 monster; Special Summon 1 monster \"Fur Hire\" from your hand or Deck, whose Level is 1 higher or 1 lower than the Tributed monster had on the field. You cannot declare attacks the turn you activate this card, except with monsters \"Fur Hire\".",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "fur hire" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
