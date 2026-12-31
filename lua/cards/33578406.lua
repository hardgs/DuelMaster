-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(33578406, "Original Bamboo Sword", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "The equipped monster gains 0 ATK. When the equipped monster inflicts battle damage by a direct attack: You can destroy all monsters your opponent controls. You can send this equipped card to the GY; equip 1 \"Bamboo Sword\" Equip Spell from your Deck to 1 face-up monster on the field, except \"Original",
    operation = function(g)
      kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 0, dur = "end_turn" })
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster" }, n = { min = 1, max = 99, all = true } } })
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "both", where = "field", filter = {}, n = { min = 1, max = 1 } } })
    end,
  }
end)
