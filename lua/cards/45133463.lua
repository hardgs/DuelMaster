-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(45133463, "Call of the Reaper", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate only when a monster(s) is Special Summoned from your Graveyard. Select and Special Summon 1 \"Supay\" or 1 \"Fire Ant Ascator\" from your Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "grave", filter = { names = { "supay", "fire ant ascator" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
