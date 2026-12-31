-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(35726888, "Foolish Burial Goods", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Send 1 Spell/Trap from your Deck to the GY.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
    end,
  }
end)
