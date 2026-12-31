-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4168871, "Cards for Black Feathers", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Banish 1 \"Blackwing\" monster from your hand; draw 2 cards. You cannot Special Summon during the turn you activate this card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 2, who = "me" })
    end,
  }
end)
