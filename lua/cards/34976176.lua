-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(34976176, "Blackwing - Chinook the Snow Blast", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "You can send this card from your hand or field to the GY, then target 1 face-up monster your opponent controls; send 1 \"Blackwing\" Synchro Monster or 1 \"Black-Winged Dragon\" from your Extra Deck to the GY, and if you do, until the end of this turn, the targeted monster loses 700 ATK, also negate its",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "opponent", filter = { kind = "monster", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { names = { "blackwing", "black-winged dragon" }, race = "Dragon", kind = "monster", isSynchro = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "stat", sel = { t = "target", n = { min = 1, max = 99, all = true } }, atk = -700, dur = "end_turn" })
      kit.op(g, { op = "addProp", sel = { t = "target", n = { min = 1, max = 99, all = true } }, prop = "negated_effects", dur = "permanent" })
    end,
  }
end)
