-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72883039, "Infinite Light", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Activate this card by sending 1 face-up \"Infinite Machine\" from your Spell & Trap Zone to the GY. This face-up card cannot be destroyed by your opponent's card effects. Neither player can target \"Timelord\" monsters you control with card effects, or return \"Timelord\" monsters from the field to the De",
    operation = function(g)
      kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "timelord" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "shuffle" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you control no monsters: You can Special Summon up to 1 \"Timelord\" monster each from your hand, Deck, and GY, with different names, ignoring their Summoning conditions.",
    condition = function(g) return #g:monsters(g.player) == 0 end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "timelord" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, pos = "attack" })
    end,
  }
end)
