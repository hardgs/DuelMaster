-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(59160188, "Lair of Darkness", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "if you would Tribute a monster you control to activate a card effect, you can Tribute 1 DARK monster your opponent controls, even though you do not control it.",
    operation = function(g)
      kit.op(g, { op = "tribute", sel = { t = "cards", who = "opponent", where = "monster", filter = { attribute = "DARK", kind = "monster" }, n = { min = 1, max = 1 } } })
    end,
  }
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "during the End Phase: Special Summon as many \"Torment Tokens\" (Fiend/DARK/Level 3/ATK 1000/DEF 1000) as possible to the turn player's field in Defense Position, up to the number of monsters Tributed this turn while this card was face-up.",
    operation = function(g)
      kit.op(g, { op = "token", count = 1, name = "as many \"Torment Tokens", atk = 0, def = 0, level = 3, attribute = "DARK", pos = "defense" })
    end,
  }
end)
