-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(90884403, "Phantasmal Lord Ultimitl Bishbaalkin", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
  }
  c:continuous{
    range = { "monster" },
    description = "This card gains 1000 ATK for each monster on the field.",
    stat = { atk = function(g, t) return 1000 * #kit.candidates({ t = "cards", who = "both", where = "monster", filter = { kind = "monster" } }, g) end },
  }
  c:ignition{
    range = { "monster" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during either player's Main Phase: You can Special Summon the same number of \"Utchatzimime Tokens\" (Fiend-Type/DARK/Level 1/ATK 0/DEF 0) on each player's field in Defense Position, so as to Summon as many as possible, also this card cannot attack for the rest of this turn.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "the same number of \"Utchatzimime Tokens", atk = 0, def = 0, level = 1, attribute = "DARK", pos = "defense" })
      kit.op(g, { op = "addProp", sel = { t = "self", n = { min = 1, max = 99, all = true } }, prop = "cannot_attack", dur = "end_turn" })
    end,
  }
end)
