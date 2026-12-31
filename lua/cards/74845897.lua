-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74845897, "Rekindling", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Special Summon from your GY as many FIRE monsters as possible with 200 DEF, but banish them during the End Phase of this turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "banished" }, filter = { attribute = "FIRE", kind = "monster", def = 200 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
