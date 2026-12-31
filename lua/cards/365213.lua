-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(365213, "Arrive in Light", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is activated: Place 1 Level 1 Dragon monster from your hand or Deck on top of the Deck. Neither player can return \"Stardust Dragon\", or a Synchro Monster that lists \"Stardust Dragon\" in its text, from the field to the Extra Deck. If a Synchro Monster(s) is Special Summoned (except dur",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Draw 1 card.", "Special Summon 1 Tuner from your hand." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "draw", n = 1, who = "me" })
      end
      if opt == 2 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster", isTuner = true }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
