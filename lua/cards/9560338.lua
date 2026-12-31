-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(9560338, "Reaper of Prophecy", function(c)
  c:trigger{
    range = { "monster" },
    speed = 1,
    event = "summoned",
    description = "When this card is Normal or Special Summoned: You can activate this effect; apply as many effects as possible, based on the number of \"Spellbook\" Spell Cards with different names in your Graveyard.",
    condition = function(g) return kit.self_ok(g, "card") end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "3 or more: This card gains 600 ATK.", "4 or more: Add 1 \"Spellbook\" Spell Card from your Deck to your hand.", "5 or more: Special Summon 1 Level 5 or higher DARK Spellcaster-Type monster from" }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "stat", sel = { t = "event", n = { min = 1, max = 99, all = true } }, atk = 600, dur = "end_turn" })
      end
      if opt == 2 then
        kit.op(g, { op = "add", sel = { t = "search", who = "me", where = "deck", filter = { names = { "spellbook" }, kind = "spell" }, n = { min = 1, max = 1 } }, reveal = true })
      end
      if opt == 3 then
        kit.op(g, { op = "summon", sel = { t = "search", who = "me", where = "deck", filter = { race = "Spellcaster", attribute = "DARK", kind = "monster", levelMin = 5 }, n = { min = 1, max = 1 } }, pos = "attack" })
      end
    end,
  }
end)
