-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(52566270, "Epsilon The Magnet Warrior", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Normal or Special Summoned: You can send 1 Level 4 or lower \"Magnet Warrior\" monster from your Deck to the GY, except \"Epsilon The Magnet Warrior\"; this card's name becomes the sent monster's name (until the End Phase), then you can Special Summon 1 \"Magnet Warrior\" or \"Magna Warrior",
    condition = function(g) return kit.self_ok(g, "card") end,
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "field", n = 1, filter = { names = { "magnet warrior" }, race = "Warrior", kind = "monster", levelMax = 4 } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "magnet warrior", "magna warrior" }, race = "Warrior", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
