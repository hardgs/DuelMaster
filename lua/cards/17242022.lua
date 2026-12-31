-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(17242022, "Red-Eyes Black Dragon Exceed", function(c)
  c:continuous{
    range = { "monster" },
    description = "Unaffected by your opponent's activated Spell or monster effects.",
    props = { "indestructible_effect" },
  }
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can Special Summon 1 Level 8 or lower monster from your hand or GY.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { kind = "monster", levelMax = 8 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
