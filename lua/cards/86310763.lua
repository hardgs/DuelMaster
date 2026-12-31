-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(86310763, "Radiance of the Voiceless Voice", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "During the Main Phase: You can activate 1 of these effects; \u{25cf} Shuffle 1 LIGHT Ritual Monster (Warrior or Dragon) or 1 Ritual Spell from your hand or GY into the Deck, and if you do, add to your hand, or Special Summon, 1 \"Voiceless Voice\" monster from your Deck.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Target cards your opponent controls, up to the number of LIGHT Ritual Monsters (" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "destroy", sel = { t = "cards", who = "both", where = "monster", filter = {}, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
