-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57329501, "Marincess Dive", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Activate 1 of the following effects. For the rest of this turn after this card resolves, you cannot Special Summon monsters, except WATER monsters.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 non-Link \"Marincess\" monster in your GY; Special Summon it.", "If \"Marincess Battle Ocean\" is in your Field Zone: Special Summon 1 \"Marincess\" " }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "cards", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { names = { "marincess" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
