-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(81788994, "Curse of the Shadow Prison", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Each time a \"Shaddoll\" monster(s) is sent to the GY by a card effect, place 1 Spellstone Counter on this card for each sent monster. All monsters your opponent controls lose 100 ATK for each Spellstone Counter on this card during your opponent's turn only. Each time you Fusion Summon a \"Shaddoll\" Fu",
    operation = function(g)
      kit.op(g, { op = "counter", mode = "add", kind = "Spellstone", n = 1, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = -100, dur = "end_turn" })
      kit.op(g, { op = "counter", mode = "remove", kind = "Spellstone", n = 3, sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
