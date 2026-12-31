-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93912845, "Revival Gift", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "Select 1 Tuner monster from your Graveyard and Special Summon it. Its effects are negated. Special Summon 2 \"Gift Fiend Tokens\" (Fiend-Type/DARK/Level 3/ATK 1500/DEF 1500) to your opponent's side of the field.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "target", n = { min = 1, max = 99, all = true } }, pos = "attack" })
      kit.op(g, { op = "token", count = 2, name = "Gift Fiend Tokens", atk = 0, def = 0, level = 3, attribute = "DARK" })
    end,
  }
end)
