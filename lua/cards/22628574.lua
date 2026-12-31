-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(22628574, "Fake Feather", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Send 1 \"Blackwing\" monster from your hand to the Graveyard and select 1 Normal Trap Card in your opponent's Graveyard. The effect of this card will be same as the selected Normal Trap Card.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "blackwing" }, kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
