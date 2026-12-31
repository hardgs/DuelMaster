-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77313225, "Rciela, Sinister Soul of the White Forest", function(c)
  c:trigger{
    range = { "monster", "hand" },
    speed = 1,
    event = "special_summoned",
    limit = { count = 1, per = "turn", scope = "name" },
    description = "If this card is Special Summoned: You can send 1 Spell/Trap from your hand or field to the GY; add 1 \"White Forest\" card or 1 LIGHT Spellcaster monster from your Deck to your hand.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "white forest" }, race = "Spellcaster", attribute = "LIGHT", kind = "monster" }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
  c:continuous{
    range = { "monster" },
    description = "Illusion and Spellcaster Synchro Monsters you control gain 500 ATK, also they cannot be destroyed by your opponent's card effects.",
    stat = { atk = 500 },
    appliesTo = function(g, t) return t.controller == g.player and kit.matches({ race = "Spellcaster", kind = "monster", isSynchro = true }, t, g) end,
  }
end)
