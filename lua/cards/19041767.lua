-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(19041767, "Gemini Summoner", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your opponent's End Phase: You can pay 500 LP; Normal Summon/Set 1 Gemini monster from your hand or Normal Summon 1 face-up Gemini monster you control.",
    condition = function(g) return g.phase == "end" and (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "setCard", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, zone = "monster" })
    end,
  }
end)
