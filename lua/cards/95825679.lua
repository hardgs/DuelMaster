-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(95825679, "Archfiend's Awakening", function(c)
  c:continuous{
    range = { "monster" },
    description = "Cannot be destroyed by battle, except by battle with a Ritual Monster, and cannot be destroyed by monster effects, except those of Ritual Monsters.",
    props = { "indestructible_battle" },
  }
  c:ignition{
    range = { "hand" },
    description = "If this Ritual Summoned card you control is sent to your GY by an opponent's card: You can Special Summon 1 \"Summoned Skull\" from your hand, Deck, or GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { names = { "summoned skull" }, kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
