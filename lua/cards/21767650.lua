-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21767650, "Mermail Abyssmander", function(c)
  c:ignition{
    range = { "grave" },
    description = "You can banish this card from your Graveyard to activate 1 of these effects; \u{25cf} Increase the Levels of all \"Mermail\" monsters you currently control by 1.",
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Increase the Levels of all \"Mermail\" monsters you currently control by 2." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "level", sel = { t = "cards", who = "both", where = "monster", filter = { names = { "mermail" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, delta = 2, dur = "end_turn" })
      end
    end,
  }
end)
