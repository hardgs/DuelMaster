-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91422370, "Zenmailstrom", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Tribute 1 \"Wind-Up\" monster with 1500 or more ATK; Special Summon 1 \"Wind-Up\" monster from your hand, then you can Special Summon 1 \"Wind-Up\" monster from your Deck with the same ATK as the monster Special Summoned by this effect.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { names = { "wind-up" }, kind = "monster", atkMin = 1500 } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "wind-up" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "wind-up" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
