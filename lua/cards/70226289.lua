-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(70226289, "Witchcrafter Unveiling", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "Special Summon 1 \"Witchcrafter\" monster from your hand, and if you do, your opponent cannot activate cards or effects in response to the activation of your Spellcaster monster effects for the rest of this turn.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "witchcrafter" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
      kit.op(g, { op = "lock", who = "opponent", dur = "end_turn" })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 2,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name", group = "all" },
    description = "During your End Phase, if you control a \"Witchcrafter\" monster, while this card is in your GY: You can add this card to your hand.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toHand", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
