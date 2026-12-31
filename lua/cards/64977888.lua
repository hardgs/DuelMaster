-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(64977888, "Apprentice Piper", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "flipped",
    mandatory = true,
    description = "FLIP: You can Special Summon 1 monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
  c:trigger{
    range = { "grave", "hand" },
    speed = 1,
    event = "battle_destroyed",
    description = "If this card is destroyed by battle or card effect and sent to the Graveyard: You can Special Summon 1 monster from your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
