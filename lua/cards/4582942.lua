-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(4582942, "Vaalmonica Followed Rhythm", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Apply 1 of these effects. You must control a \"Vaalmonica\" Monster Card to activate and to resolve this effect. If you control a \"Vaalmonica\" Link Monster, you can apply both effects in sequence.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Gain 500 LP, then you can destroy 1 Spell/Trap on the field.", "Take 500 damage, then you can return 1 monster from the field to the hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
      if opt == 2 then
        kit.op(g, { op = "toHand", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
