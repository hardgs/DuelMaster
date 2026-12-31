-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40213117, "Amores of Prophecy", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Once per turn: You can reveal 1 \"Spellbook\" Spell Card in your hand; Special Summon 1 Level 4 or lower Spellcaster-Type monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Spellcaster", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
