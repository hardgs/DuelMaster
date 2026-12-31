-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(40279770, "Black Feather Beacon", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only when you take damage from a card effect. Special Summon 1 Level 4 or lower \"Blackwing\" monster from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "blackwing" }, kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
