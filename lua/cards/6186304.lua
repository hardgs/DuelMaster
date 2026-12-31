-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(6186304, "D - Force", function(c)
  c:activate{
    range = { "hand", "set" },
    speed = 1,
    description = "When this card is activated: You can add 1 \"Destiny HERO - Plasma\" from your Deck or GY to your hand. While you control \"Destiny HERO - Plasma\", apply the following effects.",
    operation = function(g)
      local opt = g:selectOption(g.player, { "You cannot draw during the Draw Phase.", "Your opponent cannot target cards you control with card effects.", "Each \"Destiny HERO - Plasma\" you control gains 100 ATK for each monster in the G" }, "Choose an effect")
      if opt == 3 then
        kit.op(g, { op = "stat", sel = { t = "cards", who = "me", where = "field", filter = { names = { "destiny hero - plasma" } }, n = { min = 1, max = 99, all = true } }, atk = 100, dur = "end_turn" })
      end
    end,
  }
end)
