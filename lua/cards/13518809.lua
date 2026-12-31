-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(13518809, "Ruin, Supreme Queen of Oblivion", function(c)
  c:continuous{
    range = { "monster" },
    description = "While this Ritual Summoned card is on the field, Ritual Monsters you control cannot be destroyed by card effects.",
    props = { "indestructible_effect" },
    appliesTo = function(g, t) return kit.matches({ kind = "monster" }, t, g) end,
  }
  c:ignition{
    range = { "monster" },
    description = "If this card destroys an opponent's monster by battle: You can inflict damage to your opponent equal to that destroyed monster's original ATK.",
    operation = function(g)
      kit.op(g, { op = "damagePer", who = "opponent", sel = { t = "event", n = { min = 1, max = 99, all = true } }, stat = "atk", mult = 1 })
    end,
  }
end)
