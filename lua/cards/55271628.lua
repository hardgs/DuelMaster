-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(55271628, "Tyrant's Throes", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate by Tributing 2 Normal Monsters (except Tokens). Neither player can Normal or Special Summon Effect Monsters.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
