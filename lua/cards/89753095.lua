-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(89753095, "Lightning Crash", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Add 1 Thunder monster from your Deck to your hand, but you cannot Normal Summon/Set monsters with that name until the end of the next turn after this card resolves.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Thunder", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
