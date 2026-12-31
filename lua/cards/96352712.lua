-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(96352712, "Overexaggeration", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "At the start of the Damage Step, if 2 monsters battle: Activate 1 of these effects; \u{25cf} Change the attacking monster to Defense Position.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Return the attack target monster to the hand.", "Destroy both battling monsters." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
