-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(7913375, "Artillery Catapult Turtle", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 monster; Special Summon 1 \"Gaia The Fierce Knight\" monster, or 1 Level 5 Dragon monster, from your hand or Deck.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "gaia the fierce knight" }, race = "Dragon", kind = "monster", level = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
