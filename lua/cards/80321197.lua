-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(80321197, "Crimson Blader", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "If this card destroys an opponent's monster by battle and sends it to the Graveyard: Your opponent cannot Normal or Special Summon Level 5 or higher monsters during their next turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
