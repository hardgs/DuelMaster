-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(85150300, "Spirit Poacher", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your opponent's Standby Phase: You can activate 1 of these effects; \u{25cf} Place 1 monster from your Deck in your Spell & Trap Zone as a face-up Continuous Spell.",
    condition = function(g) return g.phase == "standby" and (not g.isMyTurn) end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Your opponent can Special Summon 1 Monster Card with less original ATK than thei" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "spelltrap", filter = { kind = "spelltrap", faceUp = true }, n = { min = 1, max = 1 } } })
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
