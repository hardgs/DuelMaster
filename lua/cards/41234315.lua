-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(41234315, "Fake Explosion", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only when an opponent's monster declares an attack. Monsters cannot be destroyed by this battle. After damage calculation, Special Summon 1 \"Summon Reactor\u{30fb}SK\" from your hand or Graveyard.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "grave", "hand" }, filter = { names = { "summon reactor\u{30fb}sk" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
