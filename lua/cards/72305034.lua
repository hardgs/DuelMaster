-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(72305034, "Geminize Lord Golknight", function(c)
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "While this card is a Normal Monster on the field, you can Normal Summon it to have it become an Effect Monster with these effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "If this card is Normal or Special Summoned: You can add 1 Spell/Trap from your D", "This card becomes a Machine monster, also it gains 500 ATK." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { kind = "spelltrap" }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 2 then
        kit.op(g, { op = "stat", sel = { t = "self", n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
      end
    end,
  }
end)
