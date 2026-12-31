-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(24019261, "Emergency Assistance", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Activate during your Main Phase 2, to Special Summon 1 Level 4 monster from your Graveyard that was destroyed by a card effect and sent to the Graveyard this turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { kind = "monster", level = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
