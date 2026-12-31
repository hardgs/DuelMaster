-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33244944, "Contract with Exodia", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "If you have all 5 of \"Exodia the Forbidden One\", \"Right Arm of the Forbidden One\", \"Left Arm of the Forbidden One\", \"Right Leg of the Forbidden One\", and \"Left Leg of the Forbidden One\" in your Graveyard: Special Summon 1 \"Exodia Necross\" from your hand.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "exodia necross" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
