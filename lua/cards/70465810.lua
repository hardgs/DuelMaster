-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70465810, "Blackwing - Sudri the Phantom Glimmer", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "normal_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is Normal Summoned: You can add 1 card that mentions \"Black-Winged Dragon\" from your Deck to your hand, except \"Blackwing - Sudri the Phantom Glimmer\".",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "black-winged dragon" }, race = "Dragon" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can Tribute 1 monster; Special Summon 1 \"Phantom Glimmer Token\" (Winged Beast/Tuner/DARK/Level 2/ATK 700/DEF 700), then you take 700 damage.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "Phantom Glimmer", atk = 0, def = 0, level = 2, attribute = "DARK" })
    end,
  }
end)
