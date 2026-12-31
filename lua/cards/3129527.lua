-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(3129527, "Sleepy Scapegoats", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Special Summon up to 4 \"Sacrificial Sheep Tokens\" (Beast/EARTH/Level 1/ATK 0/DEF 0) in Defense Position (they cannot be Tributed for a Tribute Summon this turn), then if your opponent controls a monster, you can Special Summon 1 \"Swiftwind Panther Warrior\" from your Deck, also for the rest of this t",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "up to 4 \"Sacrificial Sheep Tokens", atk = 0, def = 0, level = 1, attribute = "EARTH", pos = "defense" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "swiftwind panther warrior" }, race = "Warrior", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "me", where = "monster", filter = { isToken = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
