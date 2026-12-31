-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(50501121, "Darklord Rebellion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 \"Darklord\" monster from your hand or face-up field to the GY; destroy 1 card on the field.",
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
