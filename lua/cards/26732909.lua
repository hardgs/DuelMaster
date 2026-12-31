-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(26732909, "Justice of Prophecy", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "phase_start",
    description = "During your End Phase, if you have activated a \"Spellbook\" Spell Card previously this turn: You can banish this card from the field; add both 1 Level 5 or higher LIGHT or DARK Spellcaster-Type monster and 1 \"Spellbook\" Spell Card from your Deck to your hand.",
    condition = function(g) return g.phase == "end" and g.isMyTurn end,
    cost = function(g)
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "spellbook" }, race = "Spellcaster", attribute = "LIGHT", kind = "spell", levelMin = 5 }, n = { min = 1, max = 1 } }, reveal = true })
    end,
  }
end)
