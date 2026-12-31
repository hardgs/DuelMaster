-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(99659159, "Dragon Mastery", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each monster you control that is equipped with a \"Dragunity\" monster(s) gains 500 ATK.",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "dragunity" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 500, dur = "end_turn" })
    end,
  }
end)
