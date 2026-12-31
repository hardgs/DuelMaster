-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(16964437, "Dark Horizon", function(c)
  c:activate{
    range = { "set" },
    speed = 2,
    description = "When you take battle or effect damage: Special Summon 1 DARK Spellcaster-Type monster from your Deck with ATK less than or equal to the damage you took.",
    operation = function(g)
      kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Spellcaster", attribute = "DARK", kind = "monster" }, n = { min = 1, max = 1 } }, pos = "attack" })
    end,
  }
end)
