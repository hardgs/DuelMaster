-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(74210057, "Texchanger", function(c)
  c:ignition{
    range = { "hand" },
    limit = { count = 1, per = "turn", scope = "name" },
    description = "when your monster is targeted for an attack: You can negate that attack, then Special Summon 1 Cyberse Normal Monster from your hand, Deck, or GY.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "hand", filter = { race = "Cyberse", kind = "monster", isNormal = true }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
