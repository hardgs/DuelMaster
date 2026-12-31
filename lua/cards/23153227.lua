-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(23153227, "Seventh Ascension", function(c)
  c:activate{
    range = { "grave" },
    speed = 1,
    limit = { count = 1, per = "turn", scope = "name" },
    description = "Take 1 card from your Deck (either a \"Barian's\" Spell/Trap, a \"Rank-Up-Magic\" Quick-Play Spell, or a \"Seventh\" Spell/Trap except \"Seventh Ascension\"), and either add it to your hand or place it on top of your Deck. If your opponent controls a monster Special Summoned from the Extra Deck: You can ban",
    cost = function(g)
      if kit.pay(g, { op = "sendFrom", from = "hand", n = 1, filter = { names = { "rank-up-magic" }, kind = "spell" } }) == false then return false end
      if kit.pay(g, { op = "banishSelf" }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
