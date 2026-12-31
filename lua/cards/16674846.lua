-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16674846, "Spirit Force", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "During your opponent's turn, at damage calculation: Make the battle damage you take from this battle 0, then you can add 1 Warrior-Type Tuner monster with 1500 or less DEF from your Graveyard to your hand.",
    condition = function(g) return (not g.isMyTurn) end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "grave", filter = { race = "Warrior", kind = "monster", defMax = 1500, isTuner = true }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
