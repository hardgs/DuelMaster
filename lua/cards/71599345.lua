-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(71599345, "Power of the Duelist", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the End Phase of this turn, check all monster effects you activated on the field or in the GY this turn. Unless they included monsters from every Attribute you declared when activating this card, you must send all cards you control to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
