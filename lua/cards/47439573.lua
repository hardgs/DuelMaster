-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(47439573, "Heartless Drop Off", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a face-up card(s) on the field and/or in the GY is added to your opponent's hand by an effect: Look at their hand, also banish the added card(s) and all cards with the same name, if any.",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
