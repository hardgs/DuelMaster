-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(31461282, "Miracle Stone", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can only control 1 \"Miracle Stone\". All Spellcaster monsters you control gain 500 ATK/DEF for each \"Fortune Fairy\" monster you control with different names.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "miracle stone" }, race = "Spellcaster", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when an attack is declared involving your \"Fortune Fairy\" monster: You can draw 1 card.",
    operation = function(g)
      kit.op(g, { op = "draw", n = 1, who = "me" })
    end,
  }
end)
