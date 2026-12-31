-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(21834870, "Fists of the Unrivaled Tenyi", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "When a Spell/Trap Card, or monster effect, is activated while you control a face-up non-Effect Monster: Negate the activation.",
    operation = function(g)
      kit.op(g, { op = "negate" })
    end,
  }
  c:activate{
    range = { "set" },
    speed = 3,
    description = "If this Set card you control is destroyed by your opponent's card effect: You can Special Summon 1 non-Effect Monster from your Extra Deck.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", isEffect = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
