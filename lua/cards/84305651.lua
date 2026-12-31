-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(84305651, "Goyo King", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "attack_declared",
    mandatory = true,
    description = "When this card declares an attack on an opponent's monster: This card gains 400 ATK for each EARTH Warrior-Type Synchro Monster you control, until the end of the Damage Step.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 400, dur = "end_turn" })
    end,
  }
  c:ignition{
    range = { "monster" },
    description = "When this card destroys an opponent's monster by battle and sends it to the Graveyard: You can activate 1 of these effects; \u{25cf} Special Summon that monster to your side of the field.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "Take control of 1 face-up monster your opponent controls." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "control", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, who = "me" })
      end
    end,
  }
end)
