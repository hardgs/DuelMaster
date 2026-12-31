-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(54734082, "Magnet Induction", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If you control a \"Magnet Warrior\" monster whose original Level is 4 or lower: Special Summon 1 Level 4 or lower \"Magnet Warrior\" monster from your Deck with a different name than the cards you control, also for the rest of this turn after this card resolves, \"Magnet Warrior\" and \"Magna Warrior\" mons",
    operation = function(g)
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "magnet warrior", "magna warrior" }, race = "Warrior", kind = "monster", levelMax = 4 }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_battle", dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "magnet warrior", "magna warrior" }, race = "Warrior", kind = "monster", levelMax = 4 }, n = { min = 1, max = 99, all = true } }, prop = "indestructible_effect", dur = "end_turn" })
    end,
  }
end)
