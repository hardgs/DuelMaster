-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85545073, "Frightfur Bear", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can equip that monster to this card as an Equip Spell Card with this effect.\n\u{25cf} The equipped monster gains 1000 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
