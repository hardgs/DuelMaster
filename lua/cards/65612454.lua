-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(65612454, "Wattcube", function(c)
  c:continuous{
    range = { "spell", "field" },
    description = "Equip only to a Thunder-Type monster. It gains 100 ATK for each Thunder-Type monster in your Graveyard.",
    stat = { atk = function(g, t) return 100 * #kit.candidates({ t = "cards", who = "me", where = "grave", filter = { race = "Thunder", kind = "monster" } }, g) end },
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "You can send this face-up card from the field to the Graveyard to have 1 face-up Thunder-Type monster you control gain 1000 ATK.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = { faceUp = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "monster", filter = { race = "Thunder", kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, atk = 1000, dur = "end_turn" })
    end,
  }
end)
