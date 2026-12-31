-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(60930169, "Broken Blocker", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a Defense Position monster you control, whose DEF is higher than its ATK, is destroyed by battle. Special Summon up to 2 monsters with the same name as that monster from your Deck in face-up Defense Position.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 2, max = 2 } }, pos = "attack" })
    end,
  }
end)
