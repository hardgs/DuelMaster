-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(57103969, "Fire Formation - Tenki", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 Level 4 or lower Beast-Warrior monster from your Deck to your hand. All Beast-Warrior monsters you control gain 100 ATK.",
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { race = "Beast-Warrior", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, reveal = true })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Beast-Warrior", kind = "monster" }, n = { min = 1, max = 99, all = true } }, atk = 100, dur = "end_turn" })
    end,
  }
end)
