-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(91027843, "Marincess Battle Ocean", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "All \"Marincess\" monsters you control gain 200 ATK, also each one gains 600 ATK for each \"Marincess\" card equipped to it. Monsters you control in the Extra Monster Zone that were Link Summoned using \"Marincess Crystal Heart\" as material are unaffected by your opponent's card effects. When you Link Su",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { names = { "marincess" }, kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 200, dur = "end_turn" })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 99, all = true } }, atk = 600, dur = "end_turn" })
      kit.op(g, { op = "extraSummon", kind = "link", sel = { t = "search", who = "me", where = "extra", filter = { names = { "marincess" }, kind = "monster" }, n = { min = 1, max = 1 } }, mats = { t = "cards", who = "me", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
