-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(56655675, "Ritual Beast Ulti-Gaiapelio", function(c)
  c:ignition{
    range = { "monster" },
    speed = 1,
    description = "Must be Special Summoned (from your Extra Deck) by banishing the above cards you control, and cannot be Special Summoned by other ways. (You do not use \"Polymerization\".) If Summoned this way, this card gains this effect.\n\u{25cf} During either player's turn, when a Spell/Trap Card, or monster effect, is a",
    operation = function(g)
      kit.op(g, { op = "banish", sel = { t = "cards", who = "me", where = "hand", filter = { names = { "ritual beast" }, race = "Beast", isRitual = true }, n = { min = 1, max = 1 } } })
      kit.op(g, { op = "negate", destroy = true })
      kit.op(g, { op = "destroy", sel = { t = "event", n = { min = 1, max = 99, all = true } } })
    end,
  }
end)
