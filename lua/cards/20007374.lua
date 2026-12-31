-- Card logic in Lua. Generated from the printed card text by scripts/generate-lua-effects.mjs.
card(20007374, "Converging Wishes", function(c)
  c:activate{
    range = { "grave" },
    speed = 2,
    description = "If you have 5 or more Dragon-Type Synchro Monsters with different names in your Graveyard: Special Summon 1 \"Stardust Dragon\" from your Extra Deck (this is treated as a Synchro Summon), but banish it during the End Phase. Equip it with this card. While equipped, it gains ATK equal to the combined AT",
    cost = function(g)
      if kit.pay(g, { op = "banishFrom", from = "grave", n = 1, filter = { race = "Dragon", kind = "monster", isSynchro = true } }) == false then return false end
      return true
    end,
    operation = function(g)
      -- effect resolves from the printed text
    end,
  }
end)
