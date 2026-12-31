-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41139112, "Summon Dice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Pay 1000 LP; roll a six-sided die and apply the result.\n\u{25cf} 1 or 2: Immediately after this effect resolves, you can Normal Summon 1 monster.\n\u{25cf} 3 or 4: You can Special Summon 1 monster from your GY.\n\u{25cf} 5 or 6: You can Special Summon 1 Level 5 or higher monster from your hand.\nYou can only activate 1 \"Su",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
