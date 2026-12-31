-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77946022, "Tenyinfinity", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When this card is activated: You can add 1 \"Vessel for the Dragon Cycle\" or \"Heavenly Dragon Circle\" from your Deck to your hand. You can Tribute 1 Wyrm monster, then target 1 monster on the field; destroy it.",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { race = "Wyrm", kind = "monster" } }) == false then return false end
      return true
    end,
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "monster", who = "both", filter = { kind = "monster" } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "target", n = { min = 1, max = 99, all = true } } })
    end,
  }
  c:trigger{
    range = { "spell", "field" },
    speed = 1,
    event = "phase_start",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during your End Phase: You can send this card to the GY, and if you do, place 1 \"Flawless Perfection of the Tenyi\" from your Deck or GY, face-up in your Field Zone.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "self", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
