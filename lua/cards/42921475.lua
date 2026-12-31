-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(42921475, "Fairy Tail - Sleeper", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "FLIP: You can Special Summon 1 monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:quick{
    range = { "monster" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "When your opponent activates a Normal Spell/Trap Card (Quick Effect): You can Tribute 1 other monster; the activated effect becomes \"Change 1 face-up monster your opponent controls to face-down Defense Position\".",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "changePos", sel = { t = "cards", who = "opponent", where = "monster", filter = { kind = "monster", faceUp = true }, n = { min = 1, max = 1 } }, pos = "facedown" })
    end,
  }
end)
