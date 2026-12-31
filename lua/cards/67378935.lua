-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67378935, "Overlay Network", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can activate 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target 1 face-up monster you control that has a Level; Special Summon 1 monster ", "Target 1 Xyz Monster you control; add 1 card attached to it to the hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "defense" })
      end
    end,
  }
end)
