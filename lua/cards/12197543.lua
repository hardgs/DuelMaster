-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(12197543, "Commander of Swords", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When your opponent draws for their normal draw in their Draw Phase: They reveal the card(s) they drew, then if any is a Spell/Trap Card, you apply 1 of these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Discard all cards they drew.", "Destroy 1 Spell/Trap Card they control." }, "Choose an effect")
      if opt == 2 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
