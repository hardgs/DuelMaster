-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(98847704, "Release Restraint Wave", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "Target 1 face-up Equip Spell Card you control; destroy the Equip Spell Card and all face-down Spell and Trap Cards your opponent controls.",
    target = function(g)
      return kit.target(g, { t = "target", n = { min = 1, max = 1 }, where = "spelltrap", who = "me", filter = { kind = "spell", faceUp = true } })
    end,
    operation = function(g)
      kit.op(g, { op = "destroy", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "spelltrap", faceUp = false }, n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
