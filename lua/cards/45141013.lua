-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45141013, "Heat Wave", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "At the start of your Main Phase 1: Neither player can Normal or Special Summon Effect Monsters, until your next Draw Phase.",
    condition = function(g) return (g.phase == "main1" or ("main1" == "main1" and g.phase == "main2")) and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
