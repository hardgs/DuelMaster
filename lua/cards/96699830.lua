-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96699830, "Born from Draconis", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "Banish all LIGHT Machine monsters from your GY and face-up from your field; Special Summon 1 Level 6 or higher LIGHT Machine monster from your hand, ignoring its Summoning conditions, and if you do, its ATK/DEF become equal to the number of monsters banished to activate this card x 500, also it is u",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Machine", attribute = "LIGHT", kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Machine", attribute = "LIGHT", kind = "monster", levelMin = 6 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
