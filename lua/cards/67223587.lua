-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(67223587, "Double Tag Team", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 2,
    description = "Activate only when you Special Summon a \"Gladiator Beast\" monster. Special Summon 1 Level 4 or lower \"Gladiator Beast\" monster from your hand or Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "deck", "hand" }, filter = { names = { "gladiator beast" }, race = "Beast", kind = "monster", levelMax = 4 }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
