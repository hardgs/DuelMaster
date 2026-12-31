-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(93138457, "Sonic Stun", function(c)
  c:trigger{
    range = { "set" },
    speed = 2,
    event = "attack_declared",
    description = "When an opponent's monster declares an attack: Negate the attack, then you can Special Summon 1 \"T.G.\" monster, or 1 Level 4 or lower Tuner, from your hand or Deck.",
    condition = function(g) return (g.attack ~= nil and g.attack.player ~= g.player) end,
    operation = function(g)
      kit.op(g, { op = "negateAttack" })
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
