-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59494222, "Gravekeeper's Inscription", function(c)
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    mandatory = true,
    description = "At the start of your Main Phase 1: Apply 1 of the following effects until the end of your opponent's turn.",
    condition = function(g) return (g.phase == "main1" or ("main1" == "main1" and g.phase == "main2")) and g.isMyTurn end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Neither player can activate card effects in the GY.", "Neither player can banish cards from the GY.", "Neither player can Special Summon monsters from the GYs." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "lock", who = "both", dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "banish", sel = { t = "cards", who = "both", where = "grave", filter = {}, n = { min = 1, max = 1 } } })
      end
      if opt == 3 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
