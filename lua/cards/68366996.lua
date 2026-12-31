-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(68366996, "Gemini Soldier", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "battle_started",
    description = "If this card battles, after damage calculation, you can Special Summon 1 Level 4 or lower Gemini monster from your Deck, except \"Gemini Soldier\".",
    condition = function(g) return (g.event.attacker ~= nil and g.event.attacker.uid == g.card.uid) end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
