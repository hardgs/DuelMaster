-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(53819808, "Temple of the Six", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a \"Six Samurai\" monster(s) is Normal or Special Summoned, place 1 Bushido Counter on this card. Monsters your opponent controls lose 100 ATK for each Bushido Counter on this card.",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Bushido", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, atk = -100, dur = "end_turn" })
    end,
  }
end)
