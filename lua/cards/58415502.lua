-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(58415502, "Royal Straight", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Send 1 \"Queen's Knight\", \"King's Knight\", and \"Jack's Knight\" from your hand and/or face-up Monster Zone to the GY, then Special Summon 1 monster from your hand, Deck, Extra Deck, or GY that mentions all of \"Queen's Knight\", \"King's Knight\", and \"Jack's Knight\".",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
