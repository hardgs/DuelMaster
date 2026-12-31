-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(73026394, "Fusion Guard", function(c)
  c:activate{
    range = { "set" },
    speed = 3,
    description = "Activate only when an effect that inflicts damage is activated. Negate its activation and effect, and randomly send 1 Fusion Monster from your Extra Deck to the Graveyard.",
    operation = function(g)
      kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = { "extra", "deck" }, filter = { kind = "monster", isFusion = true }, n = { min = 1, max = 1 } } })
    end,
  }
end)
