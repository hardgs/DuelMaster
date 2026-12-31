-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64767757, "Materiactor Critical", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When a Spell/Trap Card, or monster effect, is activated: Add 1 of your materials from a \"Materiactor\" Xyz Monster you control to your hand, and if you do, negate the activation, then apply the following effect based on the card type added.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Monster: Place 1 card from your hand on the bottom of the Deck.", "Spell: \"Materiactor\" Xyz Monsters you control gain 1000 ATK.", "Trap: You can Set that added card." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toDeck", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } }, pos = "bottom" })
      end
      if opt == 2 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "spelltrap", filter = { names = { "materiactor" }, kind = "spell", isXyz = true }, n = { min = 1, max = 1 } }, atk = 1000, dur = "end_turn" })
      end
    end,
  }
end)
