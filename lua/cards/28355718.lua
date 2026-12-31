-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(28355718, "Destiny HERO - Double Dude", function(c)
  c:continuous{
    range = { "monster" },
    description = "This card can attack twice during each Battle Phase.",
    props = { "attack_twice" },
  }
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your Standby Phase, if this card was destroyed since your last Standby Phase: You can Special Summon 2 \"Double Dude Tokens\" (Warrior-Type/DARK/Level 4/ATK 1000/DEF 1000).",
    condition = function(g) return g.phase == "standby" and g.isMyTurn end,
    operation = function(g)
      kit.op(g, { op = "token", count = 2, name = "Double Dude Tokens", atk = 0, def = 0, level = 4, attribute = "DARK" })
    end,
  }
end)
