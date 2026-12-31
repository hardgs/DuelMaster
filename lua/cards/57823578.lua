-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57823578, "Simorgh Sky Battle", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Winged Beast monsters you control cannot be targeted by your opponent's card effects, or their monsters' attacks, except your Winged Beast monster(s) with the highest ATK. You can send to the GY, this card and 2 \"Simorgh\" monsters you control with different original Attributes whose original Levels ",
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
