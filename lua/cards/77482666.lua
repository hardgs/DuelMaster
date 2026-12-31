-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(77482666, "Swiftwind Panther Warrior", function(c)
  c:quick{
    range = { "hand" },
    speed = 2,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "During the Main Phase, if this card is on the field (Quick Effect): You can Tribute 1 other monster from your hand or field, then activate 1 of these effects; \u{25cf} Special Summon 1 monster that mentions \"Dark Time Wizard\" from your hand or Deck, except \"Swiftwind Panther Warrior\".",
    cost = function(g)
      if kit.pay(g, { op = "tribute", n = 1, filter = { kind = "monster" } }) == false then return false end
      return true
    end,
    operation = function(g)
      local opt = g:selectOption(g.player, { "Send 1 Spell/Trap that mentions \"Dark Time Wizard\" from your Deck to the GY." }, "Choose an effect")
      if opt == 1 then
        kit.op(g, { op = "toGrave", sel = { t = "cards", who = "me", where = "deck", filter = { names = { "dark time wizard" }, kind = "spelltrap" }, n = { min = 1, max = 1 } } })
      end
    end,
  }
end)
